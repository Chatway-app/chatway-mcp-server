#!/usr/bin/env bash
# Builds claude-plugins/<platform>/ from the shared skills and the platform's own skills.
#
#   scripts/build-claude-plugin.sh woocommerce           build and validate
#   scripts/build-claude-plugin.sh woocommerce --check   fail if the committed bundle is out of date
#
# Written by hand: .claude-plugin/ and README.md. Generated: skills/, .mcp.json and LICENSE.
set -euo pipefail

PLATFORM="${1:-}"
MODE="${2:-}"
fail() { echo "error: $*" >&2; exit 1; }

[[ "$PLATFORM" =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?$ ]] || fail "usage: $0 <platform> [--check]"
[[ -z "$MODE" || "$MODE" == "--check" ]] || fail "unknown option $MODE"

cd "$(dirname "${BASH_SOURCE[0]}")/.."
SOURCE="platform-skills/$PLATFORM"
PLUGIN="claude-plugins/$PLATFORM"
[ -d "$SOURCE" ] || fail "$SOURCE does not exist"
[ -f "$PLUGIN/.claude-plugin/plugin.json" ] || fail "$PLUGIN/.claude-plugin/plugin.json does not exist"
[ -f "$SOURCE/shared-skills.txt" ] || fail "$SOURCE/shared-skills.txt does not exist"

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
cp .mcp.json LICENSE "$BUILD/"
find "$BUILD" -name .DS_Store -delete

if [ "$MODE" == "--check" ]; then
  for item in skills .mcp.json LICENSE; do
    diff -r -x .DS_Store "$BUILD/$item" "$PLUGIN/$item" \
      || fail "$PLUGIN is out of date. Run scripts/build-claude-plugin.sh $PLATFORM and commit the result."
  done
else
  rm -rf "$PLUGIN/skills"
  cp -R "$BUILD/skills" "$PLUGIN/skills"
  cp "$BUILD/.mcp.json" "$BUILD/LICENSE" "$PLUGIN/"
fi

# Validate the bundle as the directory will receive it.
jq -e '
  (.name | test("^[a-z0-9]([a-z0-9-]*[a-z0-9])?$")) and
  (.version | test("^[0-9]+\\.[0-9]+\\.[0-9]+$")) and
  ([.displayName, .description, .author.name] | all(type == "string" and length > 0))
' "$PLUGIN/.claude-plugin/plugin.json" > /dev/null || fail "plugin.json is missing required fields"
jq -e '.mcpServers.chatway == {"type": "http", "url": "https://mcp.chatway.app/mcp"}' "$PLUGIN/.mcp.json" > /dev/null \
  || fail ".mcp.json is missing the production endpoint"
[ "$(wc -w < "$PLUGIN/README.md")" -ge 40 ] || fail "README.md is too short"

ICON="$(jq -r '.icon // empty' "$PLUGIN/.claude-plugin/plugin.json")"
case "$ICON" in /*|*..*) fail "icon path must be relative without .." ;; esac
[ -z "$ICON" ] || [ -f "$PLUGIN/$ICON" ] || fail "icon $ICON does not exist"

for skill in "$PLUGIN"/skills/*/SKILL.md; do
  NAME="$(basename "$(dirname "$skill")")"
  [ "$(head -1 "$skill")" == "---" ] || fail "$skill is missing frontmatter"
  [ "$(sed -n 's/^name: //p' "$skill" | head -1)" == "$NAME" ] || fail "$skill name does not match its folder"
  grep -q '^description: ..*' "$skill" || fail "$skill is missing a description"
  grep -qF "\`$NAME\`" "$PLUGIN/README.md" || fail "README.md does not list $NAME"
done

UNEXPECTED="$(find "$PLUGIN" ! -type d ! -name .DS_Store \( ! -type f -o \
  ! \( -name '*.md' -o -name '*.txt' -o -name '*.json' -o -name '*.yml' -o -name '*.yaml' -o -name '*.png' -o -name '*.svg' -o -name LICENSE \) \))"
[ -z "$UNEXPECTED" ] || fail "only text, JSON, YAML and image files are allowed, no symlinks: $UNEXPECTED"

echo "$PLUGIN: OK"
