# Shared Email Inbox & Team Email Management by Chatway

Shared Email Inbox & Team Email Management by Chatway helps teams manage shared customer email, such as support@ and billing@, together with Claude.

With Claude, you can:

- See which emails wait for a reply in each shared mailbox, the longest wait first.
- Find emails that are close to your response target, which you tell Claude in the chat.
- Read long threads with the new text apart from quoted text and signatures, and find open questions and promises.
- Spot possible double replies, also when one email arrived in two shared mailboxes.
- See who gets a reply and who gets no copy, before you write it.
- Hand emails to a teammate with a brief and an action checklist.
- Search your knowledge base, summarize conversations and draft or send customer replies, including approved WhatsApp templates.
- Assign or unassign conversations, mark them unread, resolve or reopen them individually or in bulk, add internal notes and request human handoff.
- Look up customer profiles, and add, update or remove customer tags and custom data.
- Create, edit, publish, unpublish and delete Help Center articles and categories.
- Get the website live chat installation code and check the installation.
- Email technical feedback to Chatway after explicit approval.

Chatway is a shared inbox for email, website live chat, WhatsApp Business, Instagram DMs and Facebook Messenger, with a built-in AI chatbot, automations and mobile apps.

Connect your existing Chatway account or create a free account during setup. Publishing or deleting Help Center content and other confirmation-required actions need explicit approval. Other authorized actions may run immediately.

This plugin works only with shared mailboxes connected to Chatway. It does not read personal mailboxes, and it does not sign in to Gmail or Outlook. It cannot make payments, change account access or delete customer conversations.

Learn more at https://chatway.app

## Try this first

> Review our support@ shared inbox for unanswered email threads. Find unresolved questions and commitments, flag duplicate replies and draft a response for the assigned teammate.

## How the email checks work

Two read-only tools were made for shared mailboxes. Neither sends or changes anything:

| Tool | What it checks |
| --- | --- |
| `check-shared-mailboxes` | Lists each shared mailbox with its setup problems and how to fix them. Shows the emails waiting in each one: since when, who has them, whether the last reply never went out, and which ones belong to the same thread. With a response target, it marks them as on time, due soon or overdue. |
| `check-email-thread` | For one conversation: the new text of each email, apart from quoted text and signature, and which emails have no answer. Also who gets the reply, who gets no copy, other conversations of the thread, possible double replies, files that weren't saved, and whether a reply can go out. It can also check a draft. |

Chatway starts a new conversation when another person answers or the subject changes. The thread check uses the message IDs in the emails to find those conversations. It doesn't guess from a similar subject or name.

Claude reads the texts to find open questions and promises. The tools give the facts: dates, recipients, replies and threads.

The waiting list covers unresolved conversations with activity in the last 30 days, up to 500. The response target counts around the clock, without business hours or weekends.

Each mailbox is kept apart. Claude only sees the mailboxes you share with it, and is not told about related emails in the others.

## What it does not do

- It doesn't know whether an email was delivered or read. It only knows that Chatway passed it on for sending.
- It doesn't add people in CC, write to a new address, forward emails or send files. A reply goes only to the customer.
- It doesn't open files that Chatway didn't save, such as files over 8 MB or program files. It tells you that they are missing.
- It doesn't see replies sent from Gmail, Outlook or another email app.
- It doesn't know the recipients, skipped files and threads of older emails, from before Chatway saved these details. It says "unknown" for those.
- It doesn't list conversations without activity in the last 30 days.
- It can't connect or repair a mailbox. You do that in Chatway.
- It doesn't get around Chatway's anti-spam rules. A reply they hold back needs a teammate's review in Chatway.
- Replies and notes stay drafts until you approve them. If someone answers in the same thread before a reply is sent, Claude asks you again.

## Actions Claude can take

The plugin connects Claude to your Chatway account through the Chatway MCP server. Besides reading your inbox, its tools can send messages to customers, publish and delete Help Center content, and change conversations and customer details. Most tools appear only if you grant their permission when you connect.

**These run as soon as Claude calls them.** Chatway doesn't ask you to confirm. Claude may ask first, depending on your Claude settings, and the skills in this plugin tell Claude to show you a reply or change before making it.

| Tool | What it does |
| --- | --- |
| `send-message` | Sends a reply to a customer on website live chat, WhatsApp, Messenger, Instagram or email. Email replies go only to the customer, a few minutes later. On Messenger, only within 24 hours of the customer's last message. It can't be unsent. |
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
  - `chatway-email-threads`: finds the latest request, open questions, promises and other conversations of a thread.
  - `chatway-email-replies`: checks for double replies and the right recipient, drafts the answer, and sends it once you approve.
  - `chatway-mailbox-handoff`: reviews shared mailboxes and prepares a handoff with a checklist and an owner.
  - `chatway-ai-reply-assistant`: drafts replies, and sends them once you approve, using conversation history and your knowledge base.
  - `chatway-customer-context`: summarizes a customer's history before you reply.
  - `chatway-support-triage`: reviews unresolved conversations and prioritizes urgent ones.
  - `chatway-support-insights`: finds recurring issues and knowledge gaps.

The plugin contains only instructions and the MCP connection. It runs no scripts on your computer. Claude reads and updates Chatway data through the MCP server, within the inboxes and permissions you choose.

## Get started

1. Install the plugin from the Claude plugin directory.
2. Ask Claude the prompt above.
3. When Chatway's authorization screen opens, sign in or create a free account. Choose your shared mailboxes and any other inboxes Claude may use, and approve access.
4. If email isn't connected yet, [connect your mailbox in Chatway](https://chatway.app/help/getting-started/how-to-receive-emails-in-your-chatway-app).

## More example prompts

- "Which emails in billing@ are waiting, and who has them?"
- "We want to answer within 4 hours. Which emails are close to that?"
- "What did we promise Maria in this thread, and is there a sign that we did it?"
- "Did anyone already answer this customer in another mailbox?"

Feature availability depends on your Chatway plan and the permissions granted to Claude.

## Support and privacy

Chatway does not collect Claude’s own conversation history. Approved internal notes are saved only in your Chatway inbox. Technical feedback is sent only after explicit user approval and must not contain customer data or conversation content.

- Guide: [Receive emails in Chatway](https://chatway.app/help/getting-started/how-to-receive-emails-in-your-chatway-app)
- Support: [contact@chatway.app](mailto:contact@chatway.app)
- Privacy: [Privacy Policy](https://chatway.app/privacy-policy)
- [Terms of Service](https://chatway.app/terms-of-service)
- Security: see [SECURITY.md](https://github.com/Chatway-app/chatway-mcp-server/blob/main/SECURITY.md)

Gmail™ is a trademark of Google LLC. Outlook® is a trademark of Microsoft Corporation. Facebook®, Messenger®, Instagram® and WhatsApp® are trademarks of Meta Platforms, Inc. This plugin is made by Chatway and is not affiliated with or endorsed by these companies.

Licensed under the MIT License.
