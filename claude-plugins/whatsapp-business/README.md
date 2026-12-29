# WhatsApp Business Customer Support by Chatway

WhatsApp Business Customer Support by Chatway helps teams manage WhatsApp Business customer support and customer conversations with Claude.

With Claude, you can:

- See which WhatsApp Business conversations need a reply, and whether a normal reply is still allowed or only an approved template.
- Choose an approved template, check its language and variables, and preview the exact message before sending.
- Find out whether replies were sent, delivered, read or failed, with Meta's reason and a next step.
- Search your knowledge base, summarize conversations and draft or send customer replies, including approved WhatsApp templates.
- Assign or unassign conversations, mark them unread, resolve or reopen them individually or in bulk, add internal notes and request human handoff.
- Look up customer profiles, and add, update or remove customer tags and custom data.
- Create, edit, publish, unpublish and delete Help Center articles and categories.
- Get the website live chat installation code and check the installation.
- Email technical feedback to Chatway after explicit approval.

Chatway is a shared inbox for WhatsApp Business, website live chat, Instagram DMs, Facebook Messenger and email, with a built-in AI chatbot, automations and mobile apps.

Connect your existing Chatway account or create a free account during setup. Publishing or deleting Help Center content and other confirmation-required actions need explicit approval. Other authorized actions may run immediately.

This plugin works only with WhatsApp Business numbers connected to Chatway. It cannot read personal WhatsApp accounts, guarantee delivery, approve Meta templates, bypass messaging restrictions, make payments, change account access or delete customer conversations.

Learn more at https://chatway.app

## Try this first

> Which WhatsApp Business conversations need a reply? Check if a free-form response is allowed, propose an approved template when required and show me the preview.

## How the WhatsApp checks work

WhatsApp only delivers normal replies within 24 hours of the customer's last message. After that, only templates approved by Meta are delivered. Two read-only tools help with this, and neither sends anything:

| Tool | What it checks |
| --- | --- |
| `check-whatsapp-reply` | Whether a normal reply, only a template or nothing can be sent in a conversation, and why. It looks at the reply window, the connected number, human handoff and whether someone already replied. With a template, it checks the language and variables, and returns the exact text. |
| `check-whatsapp-delivery` | Whether recent replies were sent, delivered, read or failed, using what Meta reported to Chatway. Failures include Meta's reason and a next step. |

If Chatway has no status for a message, the result is unknown. That is usual for messages sent before Chatway saved delivery status.

## What it does not do

- It doesn't run campaigns, send unsolicited messages or get around the 24-hour window, opt-outs or Meta's limits.
- It can't create, edit or approve templates. You do that in Meta, then sync them in Chatway.
- It can't connect a WhatsApp number. You do that in Chatway.
- It doesn't send a message again when the first one may have arrived.
- Replies and templates stay drafts until you approve them.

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
  - `chatway-whatsapp-replies`: finds WhatsApp chats that need a reply and checks what can be sent in each one.
  - `chatway-whatsapp-templates`: chooses an approved template, checks it and shows the exact message before sending.
  - `chatway-whatsapp-delivery`: finds out what happened to a message and suggests a safe next step.
  - `chatway-ai-reply-assistant`: drafts replies, and sends them once you approve, using conversation history and your knowledge base.
  - `chatway-customer-context`: summarizes a customer's history before you reply.
  - `chatway-support-triage`: reviews unresolved conversations and prioritizes urgent ones.
  - `chatway-support-insights`: finds recurring issues and knowledge gaps.

The plugin contains only instructions and the MCP connection. It runs no scripts on your computer. Claude reads and updates Chatway data through the MCP server, within the inboxes and permissions you choose.

## Get started

1. Install the plugin from the Claude plugin directory.
2. Ask Claude the prompt above.
3. When Chatway's authorization screen opens, sign in or create a free account. Choose your WhatsApp inbox and any others Claude may use, and approve access.
4. If WhatsApp isn't connected yet, [connect your number in Chatway](https://chatway.app/help/getting-started/how-to-integrate-whatsapp-to-chatway).

## More example prompts

- "Can I still reply to Maria on WhatsApp?"
- "Send the order update template to John, but show me the message first."
- "This customer says they never got our WhatsApp message. What happened?"
- "Prioritize my unresolved WhatsApp conversations."

Feature availability depends on your Chatway plan and the permissions granted to Claude.

## Support and privacy

Chatway does not collect Claude’s own conversation history. Approved internal notes are saved only in your Chatway inbox. Technical feedback is sent only after explicit user approval and must not contain customer data or conversation content.

- Guide: [Connect WhatsApp to Chatway](https://chatway.app/help/getting-started/how-to-integrate-whatsapp-to-chatway)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

WhatsApp® and Meta® are trademarks of Meta Platforms, Inc. This plugin is made by Chatway and is not affiliated with or endorsed by Meta.

Licensed under the MIT License.
