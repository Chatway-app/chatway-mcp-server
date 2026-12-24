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
  - `chatway-real-time-events`: helps set up alerts for new Chatway messages and conversations. Works only in apps that support MCP Events.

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
