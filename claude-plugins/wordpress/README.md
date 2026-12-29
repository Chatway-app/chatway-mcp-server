# WordPress Customer Support & Live Chat by Chatway

Find out why the chat widget isn't working on your WordPress site, turn visitor complaints into reports your developer can act on, and handle customer conversations in Claude with [Chatway](https://chatway.app).

Chatway brings website live chat, WhatsApp Business, Facebook Messenger, Instagram DMs, and email together in one shared inbox.

With the permissions you grant, Claude can also send messages to customers, change conversations and customer details, and create, publish and delete Help Center content. See [Actions Claude can take](#actions-claude-can-take).

## Try this first

> Check whether Chatway is working on my WordPress site. Summarize repeated widget installation problems and prepare a developer-ready report with reproduction steps.

## What you can do

- **WordPress widget check:** Give Claude a page on your site. It checks whether the Chatway code is there, missing, added twice, held back by an optimization or cookie-consent tool, or from another account, and gives you the WordPress steps to fix it.
- **Developer reports:** Group what visitors reported by symptom and page, with device, browser, steps to reproduce and conversation links. Suspected causes are marked as unconfirmed.
- **Several WordPress sites:** See which problems are on one site and which are on many, with each site's conversations kept separate.
- **Site setup:** Install the Chatway WordPress plugin, then confirm in stages that the code is there, the widget shows and messages arrive.
- **Everyday support:** Triage unresolved conversations, review a customer's history, draft replies from your knowledge base and find recurring questions.

## How the WordPress check works

The `diagnose-wordpress-site` tool loads the one public page you name, like a visitor who isn't signed in, and compares it with your Chatway account's own record of the plugin. It reports the theme name and Chatway plugin version only when they are known. If the page can't be loaded or fully checked, it says the result is unknown.

## What it does not do

- It has no access to WordPress admin. It can't install, update or change plugins, themes or settings, or read server logs.
- It can't see whether the widget is visible in a browser. You confirm that.
- It never names a theme or plugin conflict as the cause without evidence.
- It can't look up WooCommerce orders, payments or carts.
- Replies stay drafts until you approve them.

## Actions Claude can take

The plugin connects Claude to your Chatway account through the Chatway MCP server. Besides reading your inbox, its tools can send messages to customers, publish and delete Help Center content, and change conversations and customer details. Most tools appear only if you grant their permission when you connect.

**These run as soon as Claude calls them.** Chatway doesn't ask you to confirm. Claude may ask first, depending on your Claude settings, and the skills in this plugin tell Claude to show you a reply or change before making it.

| Tool | What it does |
| --- | --- |
| `send-message` | Sends a reply to a customer on website live chat, WhatsApp, Messenger, Instagram or email. It can't be unsent. |
| `send-whatsapp-template` | Sends an approved WhatsApp template to a customer. It can't be unsent. |
| `assign-conversation` | Assigns one conversation to a teammate, or removes them from it. |
| `resolve-conversation` | Marks one conversation as resolved. |
| `unresolve-conversation` | Reopens one conversation. |
| `mark-conversation-unread` | Marks a conversation as unread for your teammates. |
| `handoff-to-human` | Requests a human for a conversation and stops AI replies while the handoff is active. |
| `add-note` | Adds an internal note that customers can't see. |
| `add-tag` | Adds a tag to a customer, and creates the tag if it doesn't exist. |
| `remove-tag` | Removes a tag from a customer. |
| `add-custom-data` | Adds a custom field value to a customer. |
| `update-custom-data` | Changes a customer's custom field value. |
| `remove-custom-data` | Deletes a customer's custom field value. |
| `create-help-center-article` | Creates a draft Help Center article. |
| `create-help-center-category` | Creates a hidden Help Center category. |
| `update-help-center-article` | Edits or moves an article that isn't published. |
| `update-help-center-category` | Renames or reorders a category. |

**These need your approval first.** The first call changes nothing and returns a confirmation for Claude to show you.

| Tool | What it does |
| --- | --- |
| `publish-help-center-article` | Makes an article public. |
| `unpublish-help-center-article` | Takes an article off your public Help Center. |
| `delete-help-center-article` | Deletes an article. |
| `publish-help-center-category` | Makes a category public. |
| `unpublish-help-center-category` | Hides a category from your public Help Center. |
| `delete-help-center-category` | Deletes an empty category. |
| `update-help-center-article` | Edits a published article. The change is public immediately. |
| `update-help-center-category` | Renames a category that has published articles. |
| `assign-conversation`, `resolve-conversation`, `unresolve-conversation` | Changes more than one conversation at once. |
| `send-feedback` | Emails a short problem report to the Chatway team. See below. |

No tool can make payments, change who has access to your Chatway account, or delete conversations.

### Feedback to the Chatway team

If a Chatway tool fails, Claude can offer to email a short problem report to the Chatway team, so we can fix it. Claude shows you the full report first, and nothing is sent until you approve it. The report has only the problem description and the name of the AI app you use. Your account email and websites are not included. It must not include customer messages, conversation summaries, customer data or passwords.

## What's included

- **MCP server**: `.mcp.json` connects Claude to `https://mcp.chatway.app/mcp`. The first time Claude uses it, you authorize Chatway with OAuth. Create a free account without a password or sign in to your existing one. No API key is stored in the plugin.
- **Skills** in `skills/`:
  - `chatway-wordpress-setup`: installs Chatway on a WordPress site and verifies it in stages.
  - `chatway-wordpress-troubleshooting`: finds out why the widget isn't working and writes the developer report.
  - `chatway-wordpress-sites`: compares problems across several WordPress sites.
  - `chatway-ai-reply-assistant`: drafts replies, and sends them once you approve, using conversation history and your knowledge base.
  - `chatway-customer-context`: summarizes a customer's history before you reply.
  - `chatway-support-triage`: reviews unresolved conversations and prioritizes urgent ones.
  - `chatway-support-insights`: finds recurring issues and knowledge gaps.

The plugin contains only instructions and the MCP connection. It runs no scripts on your computer. Claude reads and updates Chatway data through the MCP server, within the inboxes and permissions you choose. When you ask for a site check, Chatway's server loads the public page you name.

## Get started

1. Install the plugin from the Claude plugin directory.
2. Ask Claude the prompt above, or "Is Chatway installed on myblog.com?"
3. When Chatway's authorization screen opens, sign in or create a free account. Choose the inboxes Claude may use, and approve access.
4. If Chatway isn't on your site yet, ask "Add Chatway to my WordPress site."

## More example prompts

- "The chat widget disappeared after I installed a caching plugin. What should I check?"
- "Visitors say the contact form is broken. Write a report for my developer."
- "Which of my WordPress sites have chat widget problems?"
- "Prioritize my unresolved website conversations."

Feature availability depends on your Chatway plan and the permissions granted to Claude.

## Support and privacy

- Guides: [Chatway for WordPress](https://chatway.app/help/chatway-for-wordpress)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

WordPress® and WooCommerce® are trademarks of their respective owners. This plugin is made by Chatway and is not affiliated with or endorsed by the WordPress Foundation or Automattic.

Licensed under the MIT License.
