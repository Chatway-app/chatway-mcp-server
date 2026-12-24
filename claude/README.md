# Chatway Customer Support for Claude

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

The plugin connects Claude to your Chatway account. With the permissions you grant, Claude can:

- **Send messages to customers:** replies in any connected channel, and approved WhatsApp templates. A sent message can't be unsent.
- **Change conversations:** assign or unassign teammates, resolve, reopen, mark as unread, and request a human handoff.
- **Change customer details:** add internal notes, and add, change or remove tags and custom data.
- **Change your Help Center:** create, edit, publish, unpublish and delete articles and categories. Publishing makes them public, and deleting removes them.
- **Send feedback to Chatway:** see below.

Chatway asks for your approval before it publishes, unpublishes or deletes Help Center content, edits a published article, or assigns, resolves or reopens several conversations at once. The skills in this plugin also tell Claude to show you a reply or change before making it.

Claude can't make payments, change who has access to your Chatway account, or delete conversations.

### Your conversations with Claude

Chatway does not collect your conversation history with Claude. It receives only what Claude sends when it uses a Chatway tool, such as a search, a reply or a note.

Internal notes, including summaries for your team, are added only after you approve them. They are saved only in your Chatway inbox, where your team can read them, and customers never see them.

### Feedback to the Chatway team

If a Chatway tool fails, Claude can offer to email a short problem report to the Chatway team, so we can fix it. Claude shows you the full report first, and nothing is sent until you approve it. The report has the problem description, your account email, your website domains and platforms, and the name of the AI app you use. It must not include customer messages, conversation summaries, customer data or passwords.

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
