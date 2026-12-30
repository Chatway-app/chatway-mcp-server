# Facebook Messenger Customer Support by Chatway

Facebook Messenger Customer Support by Chatway helps teams manage Facebook Messenger customer support for one or more business Pages with Claude.

With Claude, you can:

- See whether each connected Facebook Page still works, and how to fix it when it doesn't.
- Find the Messenger chats waiting on each Page, with the ones that run out of time first.
- Check whether a chat can still be answered, and why a reply failed.
- Prepare a handoff per Page, with the question, the deadline, the owner and the next step.
- Search your knowledge base, summarize conversations and draft or send customer replies, including approved WhatsApp templates.
- Assign or unassign conversations, mark them unread, resolve or reopen them individually or in bulk, add internal notes and request human handoff.
- Look up customer profiles, and add, update or remove customer tags and custom data.
- Create, edit, publish, unpublish and delete Help Center articles and categories.
- Get the website live chat installation code and check the installation.
- Email technical feedback to Chatway after explicit approval.

Chatway is a shared inbox for Facebook Messenger, Instagram DMs, WhatsApp Business, website live chat and email, with a built-in AI chatbot, automations and mobile apps.

Connect your existing Chatway account or create a free account during setup. Publishing or deleting Help Center content and other confirmation-required actions need explicit approval. Other authorized actions may run immediately.

This plugin works only with Facebook Pages connected to Chatway. It does not read personal Messenger accounts, open Meta Business Suite, publish posts, manage public comments or bypass Meta's messaging rules. It cannot make payments, change account access or delete customer conversations.

Learn more at https://chatway.app

## Try this first

> Check our Facebook Messenger Page inboxes for messages awaiting a reply, explain any reply restrictions and prepare a handoff for the appropriate Page team.

## How the Messenger checks work

Two read-only tools were made for Facebook Pages. Neither sends or changes anything:

| Tool | What it checks |
| --- | --- |
| `check-messenger-pages` | Asks Facebook whether Chatway still has access to each Page and receives its messages, and says how to fix a problem. Lists the chats waiting on each Page, who has them and how long a reply is still possible. |
| `check-messenger-reply` | For one chat: the Page it belongs to, whether a reply can be sent now, whether Facebook accepted the last reply and why not, which ad, product, link or earlier message the customer refers to, and customers with the same name on your other Pages. It can also check that a draft isn't too long for Messenger. |

Claude can send a reply, after your approval, for 24 hours after the customer's last message. From then until 7 days, Facebook only allows a reply that a person sends. Claude only prepares a draft, and a teammate sends it from the Chatway inbox. Chatway enforces this: `send-message` returns an error after 24 hours. The tools tell you which of the two applies, and when it ends.

The waiting list covers unresolved chats with activity in the last 30 days, up to 500. A chat stays on it when Facebook refused the last reply or only a part of it was sent.

Each Page is kept apart. Facebook gives a customer a different ID on every Page, so two chats with the same name are shown as a possible match, never as the same person.

If Facebook doesn't answer, the result says "unknown" instead of guessing. Messages and replies from before Chatway saved this information also have less detail.

## What it does not do

- It doesn't describe photos, videos, posts or links. It gives you the link, or suggests a question for the customer.
- It doesn't always know which ad a chat came from. Facebook only shares this for some Pages and messages.
- It doesn't send Messenger replies more than 24 hours after the customer's last message. It drafts them for a teammate to send. After 7 days, Facebook doesn't deliver a reply.
- It doesn't list chats without activity in the last 30 days.
- It doesn't see replies sent in the Messenger app or Meta Business Suite, or whether the customer read a message.
- It can't connect or repair a Facebook Page. You do that in Chatway.
- Replies and notes stay drafts until you approve them.

## Actions Claude can take

The plugin connects Claude to your Chatway account through the Chatway MCP server. Besides reading your inbox, its tools can send messages to customers, publish and delete Help Center content, and change conversations and customer details. Most tools appear only if you grant their permission when you connect.

**These run as soon as Claude calls them.** Chatway doesn't ask you to confirm. Claude may ask first, depending on your Claude settings, and the skills in this plugin tell Claude to show you a reply or change before making it.

| Tool | What it does |
| --- | --- |
| `send-message` | Sends a reply to a customer on website live chat, WhatsApp, Messenger, Instagram or email. On Messenger, only within 24 hours of the customer's last message. It can't be unsent. |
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
  - `chatway-messenger-pages`: finds the right Page, checks its connection, and works out what a message refers to.
  - `chatway-messenger-replies`: checks whether a chat can be answered, explains failed replies, avoids double replies and drafts the answer.
  - `chatway-messenger-handoff`: prepares a handoff or plan per Page, and finds questions that keep coming back.
  - `chatway-ai-reply-assistant`: drafts replies, and sends them once you approve, using conversation history and your knowledge base.
  - `chatway-customer-context`: summarizes a customer's history before you reply.
  - `chatway-support-triage`: reviews unresolved conversations and prioritizes urgent ones.
  - `chatway-support-insights`: finds recurring issues and knowledge gaps.

The plugin contains only instructions and the MCP connection. It runs no scripts on your computer. Claude reads and updates Chatway data through the MCP server, within the inboxes and permissions you choose.

## Get started

1. Install the plugin from the Claude plugin directory.
2. Ask Claude the prompt above.
3. When Chatway's authorization screen opens, sign in or create a free account. Choose your Facebook Pages and any other inboxes Claude may use, and approve access.
4. If Messenger isn't connected yet, [connect your Facebook Page in Chatway](https://chatway.app/help/getting-started/how-to-integrate-facebook-messenger-to-chatway).

## More example prompts

- "Are all our Facebook Pages connected and receiving messages?"
- "Can I still answer Maria on Messenger?"
- "Why didn't our reply to this Messenger customer go out?"
- "Which questions keep coming back on our Outlet Page?"

Feature availability depends on your Chatway plan and the permissions granted to Claude.

## Support and privacy

Chatway does not collect Claude’s own conversation history. Approved internal notes are saved only in your Chatway inbox. Technical feedback is sent only after explicit user approval and must not contain customer data or conversation content.

- Guide: [Connect Facebook Messenger to Chatway](https://chatway.app/help/getting-started/how-to-integrate-facebook-messenger-to-chatway)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

Facebook®, Messenger®, Instagram®, WhatsApp® and Meta® are trademarks of Meta Platforms, Inc. This plugin is made by Chatway and is not affiliated with or endorsed by Meta.

Licensed under the MIT License.
