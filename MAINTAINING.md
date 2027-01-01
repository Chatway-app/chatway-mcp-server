# Maintaining this listing

This guide is for Chatway team members who maintain the listings in this repository. For setup
instructions, see the [README](README.md).

## Repository layout

```
server.json                          MCP Registry manifest
gemini-extension.json                Gemini CLI extension manifest (must stay at the repo root)
GEMINI.md                            Context loaded by Gemini CLI for the extension
.cursor-plugin/plugin.json           Grok Build desktop plugin manifest (formerly Cursor; includes the MCP server)
rules/chatway.md                     Grok Build desktop rule loaded by the plugin
.grok-plugin/plugin.json             Grok Build terminal plugin manifest
.claude-plugin/plugin.json           Claude plugin manifest for installs from the repository root
.mcp.json                            MCP server config loaded by the Grok Build terminal plugin and root Claude installs
plugin.json                          Hermes Agent plugin manifest (Agent Plugins v1; marks the server untrusted)
mcp.json                             MCP server config loaded by the Hermes Agent plugin
claude/                              Claude plugin submitted to the Claude plugin directory (own manifest, MCP config and skills)
claude-plugins/<platform>/           Claude plugins for one platform, such as woocommerce/, shopify/, wordpress/, whatsapp-business/, instagram-dms/, facebook-messenger/ or shared-email/ (skills, .mcp.json and LICENSE are generated)
chatgpt-plugins/<platform>/          ChatGPT plugins for one platform, such as shopify/ (skills are generated)
skills/                              Agent Skills (one folder per skill, each with a SKILL.md)
platform-skills/<platform>/          Skills used only by that platform's Claude and ChatGPT plugins, and its list of shared skills
scripts/build-claude-plugin.sh       Builds and validates a claude-plugins/<platform>/ bundle
scripts/build-chatgpt-plugin.sh      Builds and validates a chatgpt-plugins/<platform>/ bundle
llms-install.md                      Setup guide for AI agents such as Cline
openclaw/                            OpenClaw plugin published to ClawHub (own manifest, skills and dist)
devin/                               Devin plugin listed in the Devin marketplace (manifest, MCP server and logo)
assets/                              Chatway logos used by listings
.github/workflows/validate.yml       Validates server.json, gemini-extension.json and the Grok Build desktop plugin on pull requests
.github/workflows/claude-plugins.yml Rebuilds the claude-plugins/ and chatgpt-plugins/ bundles on push, using build-claude-plugin.yml and build-chatgpt-plugin.yml
.github/workflows/publish-mcp.yml    Publishes server.json to the MCP Registry on version tags
```

## Ownership and authentication

- Owned by the [Chatway-app](https://github.com/Chatway-app) GitHub organization.
- Publishing uses **GitHub OIDC** from this repository's Actions workflow. The registry grants
  the `io.github.Chatway-app/*` namespace to workflows in repos owned by the `Chatway-app` org,
  so no personal account is the publisher and **no secrets are stored** in this repo.
- The namespace is case-sensitive: it must stay `io.github.Chatway-app/...`, matching the org
  name exactly.

## Publishing an update

Published versions are immutable, so every change needs a new version.

1. Edit `server.json` and bump `version` (e.g. `1.0.0` → `1.0.1`). Listing copy (title,
   description, icons) must be approved by marketing first.
2. Open a pull request; the **Validate manifests** check must pass.
3. Merge to `main`, then tag the same version and push the tag:
   ```bash
   git tag v1.0.1
   git push origin v1.0.1
   ```
4. The **Publish to MCP Registry** workflow checks the tag matches `server.json`, validates,
   logs in via OIDC, publishes, and fails if the new version isn't returned by the registry.

Never delete or move a published tag: the registry's icon URLs point to files at that tag.

To update the pinned `mcp-publisher` version, change `MCP_PUBLISHER_VERSION` in both workflows.

## OpenClaw plugin (ClawHub)

The `openclaw/` folder is a self-contained OpenClaw package. ClawHub only packages that folder, so it
keeps its own copy of the skills rather than using the root `skills/` folder.

To publish a version on [clawhub.ai/plugins](https://clawhub.ai/plugins):

1. Bump `version` in both `openclaw/package.json` and `openclaw/openclaw.plugin.json`, and merge to
   `main`.
2. In the ClawHub publish form, enter `Chatway-app/chatway-mcp-server`, the full commit SHA of that
   merge and package path `openclaw`.

Do not tag OpenClaw releases `v*`: those tags run the MCP Registry workflow, which requires the tag
to match `server.json`. Use `openclaw-v<version>` if you want a tag.

## Gemini CLI extension updates

Gemini CLI installs from the repository's default branch (`main`) and prompts users to update when
`main` gets new commits, so merging to `main` releases the extension. Bump `version` in
`gemini-extension.json` for user-visible changes. The gallery at
[geminicli.com/extensions](https://geminicli.com/extensions/browse/) indexes repos with the
`gemini-cli-extension` topic daily.

> **Do not create GitHub Releases in this repository.** Gemini CLI installs the latest GitHub
> Release instead of `main` when one exists, so a release would pin users to an old snapshot.
> Version tags (`v*`) for the MCP Registry are fine; they are tags, not releases.

To test changes locally before merging:

```bash
gemini extensions link .
```

## Grok Build desktop plugin updates (formerly Cursor)

The Grok Build Marketplace is curated: the plugin is submitted once at
[cursor.com/marketplace/publish](https://cursor.com/marketplace/publish) and reviewed by Grok Build.
Bump `version` in `.cursor-plugin/plugin.json` for user-visible changes and keep every path in
the manifest relative. Grok Build manages how listed plugins pick up new versions; check its plugin
docs or the publisher dashboard after merging changes to `main`.

To test locally, copy this folder (not a symlink) to `~/.cursor/plugins/local/chatway`, then run
**Developer: Reload Window** in Grok Build.

## Grok Build terminal plugin updates

The [xAI plugin marketplace](https://github.com/xai-org/plugin-marketplace) lists this repository
as a remote source pinned to a commit SHA, so nothing is vendored there. The plugin is made of
`.grok-plugin/plugin.json`, `.mcp.json`, and `skills/`.

xAI's bump workflow advances the pinned SHA when `version` in `.grok-plugin/plugin.json` changes,
so bump it for user-visible changes after merging to `main`. Never force-push `main`: the pinned
commit must stay reachable or the marketplace build fails.

To test locally before merging:

```bash
grok --plugin-dir .
```

## Hermes Agent plugin updates

The [Hermes plugin catalog](https://github.com/NousResearch/hermes-agent/tree/main/plugin-catalog)
lists this repository in `plugin-catalog/chatway.yaml`, pinned to a full 40-character commit SHA.
The plugin is made of `plugin.json`, `mcp.json`, and `skills/`. No code of ours runs in Hermes.

Hermes doesn't follow `main`: an update reaches users only through a new pull request to
`NousResearch/hermes-agent` that moves the entry's `sha` (and `version`) to a commit on `main`. Bump
`version` in `plugin.json` for user-visible changes, merge to `main`, then open that PR. Never
force-push `main`: the pinned commit must stay reachable. Keep the entry's description and
`known_issues` in step with the README's Hermes section.

To test locally before merging:

```bash
hermes plugins install /path/to/chatway-mcp-server --no-enable
hermes plugins enable chatway
hermes plugins validate chatway
```

## Devin plugin updates

The [Devin marketplace](https://github.com/CognitionAI/devin-marketplace) lists the `devin/` folder
through a wrapper, `plugins/chatway/.devin-plugin/plugin.json`, that pins it to a full 40-character
commit SHA. The plugin is `devin/.devin-plugin/plugin.json` and `devin/logo.svg`. The wrapper copies
`name`, `displayName`, `description`, `shortDescription`, `homepage` and `repository` from our
manifest, so keep them in step.

Devin doesn't follow `main`: an update reaches users only through a pull request to
`CognitionAI/devin-marketplace` that moves the wrapper's `sha` to a commit on `main`. Never
force-push `main`: the pinned commit must stay reachable.

To test locally before merging:

```bash
devin plugins install --local ./devin
```

## Kiro Registry listing

Kiro's MCP server directory is submitted through the form at
[kiro.dev/registry/submit](https://kiro.dev/registry/submit/?type=mcp) (type **MCP server**), not
through a file in this repository. The listing points to this repository and the README's
**Add to Kiro** link. That link holds URL-encoded config: keep it on the production URL, with
`"disabled": false` and an empty `autoApprove`, and update it if the server URL ever changes.

## Claude plugin updates

The plugin is listed in the Claude plugin directory through the developer portal at
[claude.ai/directory/manage](https://claude.ai/directory/manage), submitted from the `claude/`
folder. The directory only accepts Markdown, text, JSON, YAML and images from organizations that
aren't Verified, so the repository root (which also holds the OpenClaw package and workflows)
can't be the submitted folder. `claude/` is self-contained: `claude/.claude-plugin/plugin.json`,
`claude/.mcp.json`, and its own copy of the skills in `claude/skills/`. Copy skill changes from the
root `skills/` folder into `claude/skills/` as well. Only add Markdown, JSON, YAML or image files to
`claude/`.

The directory follows `main` and scans each new commit, so bump `version` in
`claude/.claude-plugin/plugin.json` for user-visible changes. See the
[pre-submission checklist](https://claude.com/docs/plugins/pre-submission-checklist) for what the
directory checks.

To test locally before merging:

```bash
claude plugin validate claude
```

## Platform Claude plugins (WooCommerce, Shopify, WordPress, WhatsApp Business, Instagram DMs, Facebook Messenger, Shared Email)

Each folder in `claude-plugins/` is a separate plugin:

- `claude-plugins/woocommerce/`: **WooCommerce Customer Support by Chatway**
- `claude-plugins/shopify/`: **Shopify Customer Support by Chatway**
- `claude-plugins/wordpress/`: **WordPress Customer Support & Live Chat by Chatway**
- `claude-plugins/whatsapp-business/`: **WhatsApp Business Customer Support by Chatway**
- `claude-plugins/instagram-dms/`: **Instagram DMs & Customer Support by Chatway**
- `claude-plugins/facebook-messenger/`: **Facebook Messenger Customer Support by Chatway**
- `claude-plugins/shared-email/`: **Shared Email Inbox & Team Email Management by Chatway**

Each one is submitted on its own at [claude.ai/directory/manage](https://claude.ai/directory/manage)
from its folder, and uses the same MCP server and OAuth as `claude/`. Below, `<platform>` is
`woocommerce`, `shopify`, `wordpress`, `whatsapp-business`, `instagram-dms`, `facebook-messenger` or `shared-email`.

| To change | Edit |
|---|---|
| A shared skill | `skills/<skill>/` |
| A platform's own skill | `platform-skills/<platform>/<skill>/` |
| Which shared skills are included | `platform-skills/<platform>/shared-skills.txt` |
| Name, description, version, icon or README | `claude-plugins/<platform>/` |

Never edit `claude-plugins/<platform>/skills/`, `.mcp.json` or `LICENSE` there: the build overwrites
them. On every push that touches these files, the **Claude plugins** workflow rebuilds the bundle,
validates it, and commits it to the same branch if it changed. Bump `version` in the plugin's
`plugin.json` for user-visible changes, including changes to a shared skill.

To build and test locally before pushing:

```bash
scripts/build-claude-plugin.sh shopify
claude plugin validate claude-plugins/shopify
```

To add another platform, create `platform-skills/<platform>/` with its skills and `shared-skills.txt`,
create `claude-plugins/<platform>/` with `.claude-plugin/` and `README.md`, and add a job to
`claude-plugins.yml`.

## Platform ChatGPT plugins

Each folder in `chatgpt-plugins/` is a separate ChatGPT plugin. It uses the same skills as the Claude
plugin for that platform. OpenAI needs a different MCP URL for each plugin, so the backend also serves the
same MCP server on `/mcp/<platform>`. Release that URL before submitting the plugin.

OpenAI allows 30 characters in a name:

- `chatgpt-plugins/shopify/`: **Shopify Live Chat by Chatway**
- `chatgpt-plugins/woocommerce/`: **WooCommerce Support by Chatway**
- `chatgpt-plugins/wordpress/`: **WordPress Live Chat by Chatway**
- `chatgpt-plugins/whatsapp-business/`: **WhatsApp Support by Chatway**
- `chatgpt-plugins/instagram-dms/`: **Instagram DM Inbox by Chatway**
- `chatgpt-plugins/facebook-messenger/`: **Messenger Support by Chatway**
- `chatgpt-plugins/shared-email/`: **Shared Email Inbox by Chatway**

| To change | Edit |
|---|---|
| Skills | `skills/`, `platform-skills/<platform>/` and its `shared-skills.txt`, as for the Claude plugins |
| Listing, version, test cases or release notes | `chatgpt-plugins/<platform>/plugin.json` |
| MCP server and OAuth settings | `chatgpt-plugins/<platform>/mcp.json` |

Never edit `chatgpt-plugins/<platform>/skills/`: the build overwrites it. The **Claude plugins** workflow
rebuilds these bundles too.

To submit one, build it and zip the contents of the folder, so that `plugin.json` is at the root of the ZIP:

```bash
scripts/build-chatgpt-plugin.sh shopify
(cd chatgpt-plugins/shopify && zip -r -X ~/Desktop/chatway-shopify.zip . -x '*.DS_Store')
```

Upload it as a new plugin in the OpenAI dashboard, under the same organization. Don't upload it to the
main Chatway plugin. Never put reviewer logins in the ZIP or this repository: enter them in the dashboard.

## Verify

```bash
curl "https://registry.modelcontextprotocol.io/v0.1/servers?search=io.github.Chatway-app/chatway"
```

Or search for "chatway" on [registry.modelcontextprotocol.io](https://registry.modelcontextprotocol.io).

> The MCP Registry is in preview; data resets may occur. Being listed there does not by itself
> create a listing inside Claude, ChatGPT, or other clients.
