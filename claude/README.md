# Chatway Customer Support for Claude

**What Claude can do in your Chatway account:** with the permissions you grant, Claude can send replies and WhatsApp templates to customers; assign, unassign, resolve and reopen conversations, mark them unread and request a human; set the connection's Send Replies as agent online or offline; add notes; add, change or remove tags and custom data; create, edit, publish, unpublish and delete Help Center articles and categories; and email a problem report to the Chatway team. Customer messages and changes to a single conversation run right away. Changing several conversations at once, publishing, unpublishing or deleting Help Center content, editing published articles, and sending a problem report need your approval first. No tool can make payments, change who has access to your account, or delete conversations. [See every action](#actions-claude-can-take).

Turn Claude into your AI customer support assistant with [Chatway](https://chatway.app), an omnichannel customer support platform that brings website live chat, WhatsApp Business, Facebook Messenger, Instagram DMs, and email together in one shared inbox.

Connect Claude to Chatway using the official remote MCP server and seven ready-to-use Agent Skills. Find customer conversations, use your knowledge base to draft accurate answers, send replies directly, and hand off conversations to human agents when needed.

## What you can do

- **Omnichannel customer support:** Search, review, and reply to customer messages across connected channels from Claude.
- **AI customer service:** Draft informed replies using conversation history and your Chatway knowledge base. Chatway also offers a built-in AI chatbot and supports connecting your own AI agent through MCP.
- **Shared inbox and helpdesk workflows:** Triage unresolved conversations, assign requests, add internal notes, tags and custom data, and resolve conversations.
- **Human handoff:** Route requests that need personal attention to your support team.
- **Customer insights:** Review customer history, identify recurring issues, and discover knowledge base gaps.
- **Website and ecommerce support:** Use Chatway with Shopify, WordPress (including WooCommerce), Wix, or any website platform. Install the live chat widget and manage customer support on the go with Chatway's mobile apps.

Chatway also offers ticketing and support automations to help your team organize requests and streamline customer service.

Feature availability depends on your Chatway plan and the permissions granted to Claude.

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
| `set-agent-online-status` | Sets the connection's Send Replies as agent online or offline. |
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

### Your conversations with Claude

Chatway does not collect your conversation history with Claude. It receives only what Claude sends when it uses a Chatway tool, such as a search, a reply or a note.

The skills tell Claude to show you an internal note, including any summary, before adding it. Notes are saved only in your Chatway inbox, where your team can read them, and customers never see them.

### Feedback to the Chatway team

If a Chatway tool fails, Claude can offer to email a short problem report to the Chatway team, so we can fix it. Claude shows you the full report first, and nothing is sent until you approve it. The report has only the problem description and the name of the AI app you use. Your account email and websites are not included. It must not include customer messages, conversation summaries, customer data or passwords.

## What's included

- **MCP server**: `.mcp.json` points Claude at `https://mcp.chatway.app/mcp`. The first time Claude uses it, you authorize Chatway with OAuth, creating a free account without a password or signing in to your existing account; no API key is stored in the plugin.
- **Skills** in `skills/`:
  - `chatway-ai-reply-assistant`: drafts and sends replies using conversation history and your knowledge base.
  - `chatway-customer-context`: summarizes a customer's history and past issues before you reply.
  - `chatway-smart-routing`: finds conversations that need a human and routes them to the right agents.
  - `chatway-support-insights`: finds recurring issues, trends and knowledge gaps across conversations.
  - `chatway-support-triage`: reviews unresolved conversations and prioritizes urgent ones.
  - `chatway-install`: helps install the Chatway live chat widget on a website.
  - `chatway-connect-channels`: helps connect WhatsApp Business, Messenger, Instagram and email to your Chatway inbox.

## Example prompts

- "Find unanswered customer conversations from today and draft helpful replies using our knowledge base."
- "Send the approved replies to customers in my Chatway inbox."
- "Summarize this customer's previous conversations and identify any unresolved issues."
- "Find conversations that need human support and recommend which team members should handle them."
- "Analyze this week's support conversations and identify recurring questions we should add to our knowledge base."

## Get started

1. Install the plugin from the Claude plugin directory.
2. Ask Claude something like "Summarize my latest Chatway support conversations."
3. When Chatway's authorization screen opens, create a free account without a password or sign in to your existing account. Choose the inboxes Claude may use, and approve access.

Setup guides for every client: [developers.chatway.app](https://developers.chatway.app/mcp/guides.mcp_connect_clients).

## Support and privacy

- Website: [chatway.app](https://chatway.app)
- Help Center: [chatway.app/help](https://chatway.app/help)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

Licensed under the MIT License.
