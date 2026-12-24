# WooCommerce Customer Support by Chatway

Handle customer support for your WooCommerce store in Claude with [Chatway](https://chatway.app). Find repeated checkout and payment problems, draft replies to order and refund questions, and prepare reports your WordPress developer can act on.

Chatway brings website live chat, WhatsApp Business, Facebook Messenger, Instagram DMs, and email together in one shared inbox.

## Try this first

> Which WooCommerce payment issues repeated this week? Draft replies and a report for my WordPress developer.

## What you can do

- **Checkout troubleshooting:** Group reported payment failures by gateway, error and page. Keep "On hold" and "Failed" orders apart, and get a developer report with conversation links and reproduction steps. Suspected causes are marked as unconfirmed.
- **Order questions:** Draft replies to "Where is my order?", including a request for a missing order number.
- **Order tracking and cart self-service:** Learn how to show "Track your order" in your chat widget. Requires a paid Chatway plan.
- **Refund requests:** Compare requests with your approved policy and flag exceptions for you to decide.
- **Store setup:** Install the Chatway WordPress plugin on your store and check the connection.
- **Everyday support:** Triage unresolved conversations, review a customer's history, and find recurring questions.
- **Channels and routing:** Connect WhatsApp Business, Messenger, Instagram and email, and pass conversations to the right teammate.

## What it does not do

- It has no access to live WooCommerce data. It can't look up, verify, change, cancel or refund orders, payments, stock or carts.
- Order details come from your conversations and are treated as reported, not verified.
- Replies stay drafts until you approve them.
- If your workspace has more than one store, Claude asks which one you mean and keeps their results separate.

Chatway's built-in AI can answer questions about products, orders and carts when you turn on those store sources in Chatway. That feature is separate from this plugin.

## Actions Claude can take

The plugin connects Claude to your Chatway account. With the permissions you grant, Claude can:

- **Send messages to customers:** replies in any connected channel, and approved WhatsApp templates. A sent message can't be unsent.
- **Change conversations:** assign or unassign teammates, resolve, reopen, mark as unread, and request a human handoff.
- **Change customer details:** add internal notes, and add, change or remove tags and custom data.
- **Change your Help Center:** create, edit, publish, unpublish and delete articles and categories. Publishing makes them public, and deleting removes them.
- **Send feedback to Chatway:** see below.

Chatway asks for your approval before it publishes, unpublishes or deletes Help Center content, edits a published article, or assigns, resolves or reopens several conversations at once. The skills in this plugin also tell Claude to show you a reply or change before making it.

Claude can't make payments, change who has access to your Chatway account, or delete conversations.

### Feedback to the Chatway team

If a Chatway tool fails, Claude can offer to email a short problem report to the Chatway team, so we can fix it. Claude shows you the full report first, and nothing is sent until you approve it. The report has the problem description, your account email, your website domains and platforms, and the name of the AI app you use. It must not include customer messages, conversation summaries, customer data or passwords.

## What's included

- **MCP server**: `.mcp.json` connects Claude to `https://mcp.chatway.app/mcp`. The first time Claude uses it, you authorize Chatway with OAuth. Create a free account without a password or sign in to your existing one. No API key is stored in the plugin.
- **Skills** in `skills/`:
  - `chatway-woocommerce-setup`: installs and checks Chatway on a WooCommerce store.
  - `chatway-woocommerce-orders`: handles order status, order tracking, cart and refund questions.
  - `chatway-woocommerce-checkout`: groups checkout and payment problems and writes the developer report.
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
4. If Chatway isn't on your store yet, ask "Add Chatway to my WooCommerce store."

## More example prompts

- "Draft replies to everyone asking where their order is."
- "Check this week's refund requests against our policy and flag the exceptions."
- "How do I let customers track WooCommerce orders in the chat widget?"
- "Prioritize my unresolved store conversations."

Feature availability depends on your Chatway plan and the permissions granted to Claude.

## Support and privacy

- Guides: [Chatway for WordPress](https://chatway.app/help/chatway-for-wordpress)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

WooCommerce® and its associated designs are trademarks of Automattic Inc. This plugin is made by Chatway and is not affiliated with or endorsed by Automattic or WooCommerce.

Licensed under the MIT License.
