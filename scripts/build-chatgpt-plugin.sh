#!/usr/bin/env bash
# Builds chatgpt-plugins/<platform>/ from the shared skills and the platform's own skills.
#
#   scripts/build-chatgpt-plugin.sh shopify           build and validate
#   scripts/build-chatgpt-plugin.sh shopify --check   fail if the committed bundle is out of date
#
# Written by hand: plugin.json, mcp.json and assets/. Generated: skills/.
set -euo pipefail

PLATFORM="${1:-}"
MODE="${2:-}"
fail() { echo "error: $*" >&2; exit 1; }

[[ "$PLATFORM" =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?$ ]] || fail "usage: $0 <platform> [--check]"
[[ -z "$MODE" || "$MODE" == "--check" ]] || fail "unknown option $MODE"

cd "$(dirname "${BASH_SOURCE[0]}")/.."
SOURCE="platform-skills/$PLATFORM"
PLUGIN="chatgpt-plugins/$PLATFORM"
[ -d "$SOURCE" ] || fail "$SOURCE does not exist"
[ -f "$SOURCE/shared-skills.txt" ] || fail "$SOURCE/shared-skills.txt does not exist"
for file in plugin.json mcp.json; do [ -f "$PLUGIN/$file" ] || fail "$PLUGIN/$file does not exist"; done

BUILD="$(mktemp -d)"
trap 'rm -rf "$BUILD"' EXIT
mkdir "$BUILD/skills"

add_skill() {
  local name
  name="$(basename "$1")"
  [ -f "$1/SKILL.md" ] || fail "$1/SKILL.md does not exist"
  [ ! -e "$BUILD/skills/$name" ] || fail "skill $name is included twice"
  cp -R "$1" "$BUILD/skills/$name"
}

while IFS= read -r skill || [ -n "$skill" ]; do
  case "$skill" in ''|'#'*) continue ;; esac
  add_skill "skills/$skill"
done < "$SOURCE/shared-skills.txt"
for skill in "$SOURCE"/*/; do add_skill "${skill%/}"; done
find "$BUILD" -name .DS_Store -delete

if [ "$MODE" == "--check" ]; then
  diff -r -x .DS_Store "$BUILD/skills" "$PLUGIN/skills" \
    || fail "$PLUGIN is out of date. Run scripts/build-chatgpt-plugin.sh $PLATFORM and commit the result."
else
  rm -rf "$PLUGIN/skills"
  cp -R "$BUILD/skills" "$PLUGIN/skills"
fi

# Validate the bundle against OpenAI's limits: https://developers.openai.com/plugins/deploy/submission
CHECKS='
  .extensions["com.openai"] as $o | $o.interface as $i | $o.review.test_cases as $t |
  def text($max): type == "string" and length > 0 and length <= $max;
  def https: type == "string" and startswith("https://") and length <= 1024;
  {
    "name": (.name | text(64) and test("^[a-z0-9]+(-[a-z0-9]+)*$")),
    "version": (.version | test("^[0-9]+\\.[0-9]+\\.[0-9]+$")),
    "description": (.description | text(4000)),
    "keywords (max 25)": ((.keywords // []) | length <= 25),
    "displayName (max 30)": ($i.displayName | text(30)),
    "shortDescription (max 30)": ($i.shortDescription | text(30)),
    "longDescription (max 4000)": ($i.longDescription | text(4000)),
    "developerName": ($i.developerName | text(80)),
    "category": ($i.category | text(100)),
    "capabilities (max 20)": ($i.capabilities | length <= 20 and all(text(120))),
    "URLs": ([$i.websiteURL, $i.supportURL, $i.privacyPolicyURL, $i.termsOfServiceURL] | all(https)),
    "defaultPrompt (max 3, 128 each)": ($i.defaultPrompt | length <= 3 and all(text(128)) and (unique | length) == length),
    "positive test cases (5)": ($t.positive | length >= 5 and all(.description and .prompt and .tools_triggered and .expected_behavior)),
    "negative test cases (3)": ($t.negative | length >= 3 and all(.description and .prompt)),
    "release_notes": ($o.publication.release_notes | text(4000))
  } | to_entries | map(select(.value != true) | .key) | join(", ")'
INVALID="$(jq -r "$CHECKS" "$PLUGIN/plugin.json")" || fail "plugin.json can't be checked"
[ -z "$INVALID" ] || fail "plugin.json has missing or invalid fields: $INVALID"
# OpenAI needs a different MCP URL for each plugin; the backend serves the same server on /mcp/<platform>.
jq -e --arg url "https://mcp.chatway.app/mcp/$PLATFORM" '(.mcpServers | keys) == ["chatway"] and .mcpServers.chatway.type == "streamable-http" and .mcpServers.chatway.url == $url' \
  "$PLUGIN/mcp.json" > /dev/null || fail "mcp.json is missing the production endpoint"

for key in logo composerIcon; do
  ICON="$(jq -r --arg key "$key" '.extensions["com.openai"].interface[$key] // empty' "$PLUGIN/plugin.json")"
  case "$ICON" in ./*..*) fail "$key must not contain .." ;; ./*) ;; *) fail "$key must start with ./" ;; esac
  [ -f "$PLUGIN/$ICON" ] || fail "$key $ICON does not exist"
done

for skill in "$PLUGIN"/skills/*/SKILL.md; do
  NAME="$(basename "$(dirname "$skill")")"
  [ "$(head -1 "$skill")" == "---" ] || fail "$skill is missing frontmatter"
  [ "$(sed -n 's/^name: //p' "$skill" | head -1)" == "$NAME" ] || fail "$skill name does not match its folder"
  grep -q '^description: ..*' "$skill" || fail "$skill is missing a description"
done

UNEXPECTED="$(find "$PLUGIN" ! -type d ! -name .DS_Store \( ! -type f -o \
  ! \( -name '*.md' -o -name '*.txt' -o -name '*.json' -o -name '*.yml' -o -name '*.yaml' -o -name '*.png' -o -name '*.svg' \) \))"
[ -z "$UNEXPECTED" ] || fail "only text, JSON, YAML and image files are allowed, no symlinks: $UNEXPECTED"

jq -e '.extensions["com.openai"].review.demo_recording_url' "$PLUGIN/plugin.json" > /dev/null \
  || echo "note: review.demo_recording_url is not set. OpenAI needs a demo video before review."
echo "$PLUGIN: OK"
