# Instagram DMs & Customer Support by Chatway

Instagram DMs & Customer Support by Chatway helps teams manage Instagram DMs and customer support with Claude.

With Claude, you can:

- See which story, post, reel, product or ad a DM is about, and what is missing before you can answer.
- Check whether a DM can still be answered, and whether someone already replied.
- Turn buying questions into a short lead brief and route them to a teammate.
- Search your knowledge base, summarize conversations and draft or send customer replies, including approved WhatsApp templates.
- Assign or unassign conversations, mark them unread, resolve or reopen them individually or in bulk, add internal notes and request human handoff.
- Look up customer profiles, and add, update or remove customer tags and custom data.
- Create, edit, publish, unpublish and delete Help Center articles and categories.
- Get the website live chat installation code and check the installation.
- Email technical feedback to Chatway after explicit approval.

Chatway is a shared inbox for Instagram DMs, WhatsApp Business, website live chat, Facebook Messenger and email, with a built-in AI chatbot, automations and mobile apps.

Connect your existing Chatway account or create a free account during setup. Publishing or deleting Help Center content and other confirmation-required actions need explicit approval. Other authorized actions may run immediately.

This plugin works only with Instagram professional accounts connected to Chatway. It cannot access personal accounts, look up followers, publish posts, answer public comments, make payments, change account access or delete customer conversations.

Learn more at https://chatway.app

## Try this first

> Review Instagram DMs that reference a story or product. Identify missing context, draft useful replies and prepare a handoff brief for leads asking to buy.

## How the Instagram checks work

Instagram customers often write "how much is this?" under a story, without naming the product. Two read-only tools help with this, and neither sends anything:

| Tool | What it checks |
| --- | --- |
| `list-instagram-dms` | Which DMs are about a story, post, reel, product, ad or other media, for each connected Instagram account. It also shows who is waiting for a reply and whether the reply window is open. |
| `check-instagram-dm` | What each message in one DM refers to, whether that content is still available, what to ask when it isn't, and whether a reply can be sent now. It looks at the reply window, the connected account, human handoff and earlier replies, and can check that a draft isn't too long for Instagram. |

When a customer replies to one of your own stories, Chatway asks Instagram for its caption and link. For posts, reels and stories shared by customers, only the link is known. Stories disappear after 24 hours, so older ones are reported as expired.

If Instagram didn't share something, the result says so. That is usual for messages received before Chatway saved this information.

## What it does not do

- It doesn't describe photos, videos, stories or posts from a link. It gives you the link, or suggests a question for the customer.
- It doesn't know the name, price or stock of a tagged product. Answers come from your knowledge base, the conversation or you.
- It can't reply after Instagram's 24-hour window has closed. You can still answer in the Instagram app.
- It doesn't see replies sent in the Instagram app, or whether Instagram delivered a message.
- It can't connect an Instagram account. You do that in Chatway.
- Replies and notes stay drafts until you approve them.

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
  - `chatway-instagram-context`: finds out which story, post, product or ad a DM is about, and what to ask when that isn't clear.
  - `chatway-instagram-replies`: checks whether a DM can be answered, avoids double replies and drafts the answer.
  - `chatway-instagram-sales-handoff`: turns a buying question into a lead brief and routes it to a teammate.
  - `chatway-ai-reply-assistant`: drafts replies, and sends them once you approve, using conversation history and your knowledge base.
  - `chatway-customer-context`: summarizes a customer's history before you reply.
  - `chatway-support-triage`: reviews unresolved conversations and prioritizes urgent ones.
  - `chatway-support-insights`: finds recurring issues and knowledge gaps.

The plugin contains only instructions and the MCP connection. It runs no scripts on your computer. Claude reads and updates Chatway data through the MCP server, within the inboxes and permissions you choose.

## Get started

1. Install the plugin from the Claude plugin directory.
2. Ask Claude the prompt above.
3. When Chatway's authorization screen opens, sign in or create a free account. Choose your Instagram account and any other inboxes Claude may use, and approve access.
4. If Instagram isn't connected yet, [connect your professional account in Chatway](https://chatway.app/help/getting-started/how-to-integrate-instagram-to-chatway).

## More example prompts

- "Which Instagram DMs are waiting for a reply, and which one is most urgent?"
- "Which story is this customer asking about?"
- "Can I still answer Maria on Instagram?"
- "Is this Instagram DM a sales lead? Prepare a brief for my team."

Feature availability depends on your Chatway plan and the permissions granted to Claude.

## Support and privacy

Chatway does not collect Claude’s own conversation history. Approved internal notes are saved only in your Chatway inbox. Technical feedback is sent only after explicit user approval and must not contain customer data or conversation content.

- Guide: [Connect Instagram to Chatway](https://chatway.app/help/getting-started/how-to-integrate-instagram-to-chatway)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

Instagram®, WhatsApp® and Meta® are trademarks of Meta Platforms, Inc. This plugin is made by Chatway and is not affiliated with or endorsed by Meta.

Licensed under the MIT License.
