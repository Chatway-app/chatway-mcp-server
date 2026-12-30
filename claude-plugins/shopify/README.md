# Shopify Customer Support by Chatway

Handle customer support for your Shopify store in Claude with [Chatway](https://chatway.app). Find shoppers still waiting for an answer about Shop Pay, discounts or sizes, and draft replies to order, shipping and refund questions.

Chatway brings website live chat, WhatsApp Business, Facebook Messenger, Instagram DMs, and email together in one shared inbox.

## Try this first

> Find unanswered Shopify chats about Shop Pay, discounts or unavailable sizes. Group them by blocker and draft follow-ups.

## What you can do

- **Pre-purchase follow-up:** Find open questions about Shop Pay, discount codes and product variants. Group them by blocker, with a link to each conversation and a draft follow-up based on your store policies.
- **Order and shipping questions:** Keep unfulfilled orders, partial shipments and missing tracking apart, based on what customers report. Draft replies that ask only for missing details.
- **Order checks for your team:** See when to check the Shopify order and cart data in Chatway, and which guest shoppers need to be verified first.
- **Refund requests:** Compare requests with your approved policy and flag exceptions for you to decide.
- **Store setup:** Install the Chatway app on your Shopify store, and check that the widget works and not only that the app is installed.
- **Everyday support:** Triage unresolved conversations, review a customer's history, and find recurring questions.
- **Channels and routing:** Connect WhatsApp Business, Messenger, Instagram and email, and pass conversations to the right teammate.

## What it does not do

- It has no access to live Shopify data. It can't look up, verify, change, cancel or refund orders, fulfillments, payments, discounts, stock or carts.
- Order details come from your conversations and are treated as reported, not verified.
- A chat is never counted as an abandoned checkout or a lost sale.
- Replies stay drafts until you approve them.
- If your workspace has more than one store, Claude asks which one you mean and keeps their results separate.

Chatway's built-in AI can answer questions about products, orders, fulfillment and abandoned carts or checkouts when you turn on those store sources in Chatway. That feature is separate from this plugin.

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

### Feedback to the Chatway team

If a Chatway tool fails, Claude can offer to email a short problem report to the Chatway team, so we can fix it. Claude shows you the full report first, and nothing is sent until you approve it. The report has only the problem description and the name of the AI app you use. Your account email and websites are not included. It must not include customer messages, conversation summaries, customer data or passwords.

## What's included

- **MCP server**: `.mcp.json` connects Claude to `https://mcp.chatway.app/mcp`. The first time Claude uses it, you authorize Chatway with OAuth. Create a free account without a password or sign in to your existing one. No API key is stored in the plugin.
- **Skills** in `skills/`:
  - `chatway-shopify-setup`: installs and checks Chatway on a Shopify store.
  - `chatway-shopify-orders`: handles order, shipping, tracking and refund questions.
  - `chatway-shopify-pre-purchase`: groups open Shop Pay, discount and variant questions, and drafts follow-ups.
  - `chatway-ai-reply-assistant`: drafts replies, and sends them once you approve, using conversation history and your knowledge base.
  - `chatway-customer-context`: summarizes a customer's history before you reply.
  - `chatway-support-triage`: reviews unresolved conversations and prioritizes urgent ones.
  - `chatway-support-insights`: finds recurring issues and knowledge gaps.
  - `chatway-connect-channels`: guides you through connecting WhatsApp Business, Messenger, Instagram and email, and checks the result.
  - `chatway-smart-routing`: finds conversations that need a person and suggests who should take them.
  - `chatway-real-time-events`: covers real-time alerts for new messages and conversations. Chatway offers these for ChatGPT and OpenClaw, not for Claude yet, so Claude will tell you they aren't available.

The plugin contains only instructions and the MCP connection. It runs no scripts on your computer. Claude reads and updates Chatway data through the MCP server, within the inboxes and permissions you choose.

## Get started

1. Install the plugin from the Claude plugin directory.
2. Ask Claude the prompt above, or "Is Chatway connected on mystore.com?"
3. When Chatway's authorization screen opens, sign in or create a free account. Choose the inboxes Claude may use, and approve access.
4. If Chatway isn't on your store yet, ask "Add Chatway to my Shopify store."

## More example prompts

- "Draft replies to everyone asking where their order is."
- "Check this week's refund requests against our policy and flag the exceptions."
- "Which customers got only part of their order this week?"
- "Prioritize my unresolved store conversations."

Feature availability depends on your Chatway plan and the permissions granted to Claude.

## Support and privacy

- Guides: [Chatway for Shopify](https://chatway.app/help/chatway-for-shopify)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

[Shopify](https://www.shopify.com)® and Shop Pay® are trademarks of Shopify Inc. This plugin is made by Chatway and is not affiliated with or endorsed by Shopify.

Licensed under the MIT License.
