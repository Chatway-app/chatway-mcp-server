---
name: chatway-connect-channels
description: Connect WhatsApp Business, Facebook Messenger, Instagram and email to a Chatway inbox. Checks which channels are already connected, explains each channel's requirements, hands the user the Meta or Instagram sign-in they must complete themselves, then confirms the connection and a test message. Use when asked to connect, add, set up, reconnect or check WhatsApp, Messenger, Instagram or email in Chatway.
license: MIT
metadata:
  author: Chatway
  version: 1.0.0
---

# Connect messaging channels to Chatway

Help the user bring WhatsApp Business, Facebook Messenger, Instagram and email conversations into their Chatway inbox. Chatway connects these channels through sign-in screens hosted by Meta or Instagram, or through email forwarding, so the user always completes the authorization step themselves. Your job is to check what is already connected, prepare them, tell them exactly what to click, and confirm the result.

Full guide: https://developers.chatway.app/mcp/guides.mcp_connect_channels

## What you can and cannot do

| Action | How |
| --- | --- |
| Check which channels are connected | `get-installation-status` (no permission needed) |
| Confirm a test message arrived | `list-conversations`, then `get-conversation` (needs `read_conversations`) |
| Start or finish a WhatsApp, Messenger or Instagram connection | The user, in the Chatway dashboard and the Meta or Instagram sign-in window |
| Create the Chatway email address and set up forwarding | The user, in the Chatway dashboard and their email provider |
| Send the test reply | The user, from the Chatway inbox |
| Disconnect or delete a channel | The user only, and only if they ask |

No Chatway tool or API connects a channel for you. Never say a channel is connected because you gave instructions; check it.

## Rules

- Never ask for, accept or store Meta, Facebook, Instagram or WhatsApp passwords, OAuth tokens, access codes, SMS verification codes or mailbox passwords. If the user pastes one, tell them not to share it and don't repeat it.
- Never disconnect, delete or replace an existing channel, and never send a test message to a real customer. Ask before anything you trigger that sends a message.
- Say which steps need the user: signing in, choosing a Page, number or account, approving permissions, scanning a QR code, entering a code, or changing email forwarding.
- Connecting channels needs a Chatway **owner or admin**, and a plan that includes messaging channels. If the current plan doesn't include them, say so and stop there. Don't suggest an upgrade or a trial.

## Workflow

### 1. Check the current state

Call `get-installation-status` without a domain and read `channels`. There is one entry each for `whatsapp`, `messenger`, `instagram` and `email`:

| `status` | Meaning | Next step |
| --- | --- | --- |
| `connected` | At least one account is connected. `accounts` lists their names. | Don't connect it again unless the user wants another account. Offer to verify with a test message. |
| `disabled` | It was connected but is turned off, usually after a plan change. | Tell the user the current plan may not include it. If it does, reconnect it from the channel's page. |
| `not_connected` | Nothing is connected. | Continue with the channel's steps. |

If Chatway tools aren't available, ask the user to connect the Chatway MCP server (https://mcp.chatway.app/mcp) using https://developers.chatway.app/mcp/guides.mcp_connect_clients, or to check **Integrations → Messaging channels** in the Chatway dashboard themselves.

`connected` comes from the account's integrations. It does not prove that messages flow: a WhatsApp number can still need verification, or a token can have expired. Only a test message proves that.

### 2. Check the prerequisites

Before sending the user to sign in, confirm the channel's requirements below. If one isn't met, stop and explain what to fix first.

### 3. Hand off the authorization

Give numbered steps with the exact menus and buttons. The user opens the Chatway dashboard at https://go.chatway.app, signs in as an owner or admin, and goes to **Integrations → Messaging channels**. Popups must be allowed for go.chatway.app. Wait for them to say they've finished, then call `get-installation-status` again.

### 4. Verify messaging

Ask the user to send a message to the channel from a different account or phone (not the connected one), then call `list-conversations` and find the new conversation. `get-conversation` returns `origin` (`whatsapp`, `messenger`, `instagram` or `email`) and `social_account_identifier`. Then ask the user to reply to it from the Chatway inbox and confirm the reply arrived on the other side.

Don't use `send-message` for this test. Reply from the Chatway inbox, which sends through the channel.

### 5. Report the state

Always say which state each channel reached, and never claim a later one than you've confirmed:

1. **Setup started**: the user has the steps or has opened the channel's page.
2. **Authorization completed**: the user finished the Meta or Instagram sign-in, or created the Chatway email address.
3. **Channel connected**: `get-installation-status` shows `connected` with the account name.
4. **Messaging verified**: a test message arrived in Chatway and a reply from the inbox reached the sender.

## WhatsApp Business

Page: **Integrations → Messaging channels → Connect WhatsApp** (WhatsApp Business Integration). Help: https://chatway.app/help/getting-started/how-to-integrate-whatsapp-to-chatway

Chatway offers two ways to connect. Ask which applies:

- **"I already use WhatsApp Business"** (recommended for existing WhatsApp Business app users): keep using the WhatsApp Business app on the phone and receive the same chats in Chatway. Click **Connect WhatsApp Business → Continue with WhatsApp Business**, sign in to Meta in the popup, then scan the QR code with the WhatsApp Business app.
  - The number must already be registered in the **WhatsApp Business app**, not personal WhatsApp. If it's on personal WhatsApp, the user must move it to the Business app first.
  - The app must be up to date and the number's country must support using the app and the API together. **Check eligibility** on the page lists the current requirements.
  - The user needs the phone at hand to scan the QR code.
- **"I want to connect through Meta"** (WhatsApp Business Platform, best for new setups): click **Connect through Meta → Continue with Meta**, sign in to Meta, select or create a WhatsApp Business account, then choose an eligible number and display name and complete the verification steps. If the number is already used in the WhatsApp Business app, use the first option instead. Never tell the user to delete WhatsApp from a phone or move a number away from another provider to free it up; if Meta says the number isn't eligible, explain what Meta reported and let the user decide.

After connecting, the account table shows the connection type and status:

- **Needs verification**: click **Verify now** and enter the code Meta sends by SMS. The user enters the code in Chatway; don't ask for it.
- **Reconnect** or **Token expired. Needs Reconnection**: the Meta authorization is no longer valid. Reconnect from the same page.

Meta may need to approve the number and the business before messages flow. Meta charges for WhatsApp messages separately from the Chatway plan. Up to 10 WhatsApp accounts.

## Facebook Messenger

Page: **Integrations → Messaging channels → Connect Messenger** (Facebook Messenger Integration). Help: https://chatway.app/help/getting-started/how-to-integrate-facebook-messenger-to-chatway

1. The user needs a Facebook Page they can manage in Facebook.
2. Click **Connect Page** (or **Connect another Facebook page?** when Pages are already connected), sign in to Facebook in the popup, select the Pages to connect, and keep every requested permission switched on.
3. Chatway connects every Page selected in that window, up to 10, and syncs Messenger chats.

A customer has to message the Page first; Chatway can't start a Messenger conversation. Only Messenger chats sync, not Page comments.

If a Page doesn't appear or messages don't arrive, the user didn't select it or turned off a permission. Ask them to click **Connect another page**, select it again and approve all permissions. If they removed the Chatway app in Facebook settings, reconnecting adds it back.

## Instagram

Page: **Integrations → Messaging channels → Connect Instagram** (Instagram Integration). Help: https://chatway.app/help/getting-started/how-to-integrate-instagram-to-chatway

1. The Instagram account must be a **business or professional** account. Personal accounts can't connect; the user can switch in Instagram's settings.
2. Click **Integrate with Instagram** (or **Connect another Instagram**), sign in with Instagram, then **Allow access** with **Access and manage messages** turned on.
3. Up to 10 Instagram accounts.

If DMs don't arrive, check that message access was allowed. Reconnecting the account on the same page repeats the authorization.

## Email

Page: **Integrations → Messaging channels → Connect Email**. Help: https://chatway.app/help/getting-started/how-to-receive-emails-in-your-chatway-app

Email works by forwarding. Chatway never needs the mailbox password.

1. Click **Create a unique email**, enter a name and save. Chatway creates an address like `name@chatwaymail.com`. Each account has one address, and the name must not already be taken.
2. Click **Forward Emails** and follow the guide for the user's provider (Gmail, Outlook, Yahoo, iCloud or others) to forward their support address to the Chatway address. Gmail forwarding: https://chatway.app/help/getting-started/how-to-redirect-emails-from-gmail-g-suite-to-your-chatway-inbox
3. Gmail, Yahoo and some other providers send a verification message to the forwarding address. It arrives in the Chatway inbox. The user copies the code from it into the provider's settings themselves.

Replies from Chatway are sent from a Chatway sending address with the agent's name, and customer replies come back into the same conversation. Changing or deleting the Chatway address stops new email for the old address; past conversations stay in the inbox. Confirm with the user before they change it.

To test, send an email to the user's support address from another mailbox and check that it appears in Chatway.

## Troubleshooting

| Problem | What to do |
| --- | --- |
| The Integrations page or a channel isn't available | The user isn't an owner or admin, or the plan doesn't include messaging channels. |
| `disabled` | Usually a plan change. Check whether the current plan includes messaging channels. If it does, reconnect. |
| The sign-in popup doesn't open or closes immediately | Allow popups for go.chatway.app, disable blockers for the page, and try again in the same browser where they're signed in to Facebook or Instagram. |
| Meta says a permission is missing, or messages don't arrive | The user turned off a permission or didn't select the Page or account. Reconnect and approve everything requested. |
| WhatsApp shows Needs verification, Reconnect or Token expired | Follow the action shown next to the number on the WhatsApp page. |
| WhatsApp number is already used elsewhere | Use "I already use WhatsApp Business" for a Business app number. Moving a number away from another provider is the user's decision; don't suggest it as a quick fix. |
| `connected` but no test message appears | Wait a minute and check again. Make sure the test came from a different account, to the right Page, account, number or address. Then reconnect. |
| Email doesn't arrive | Check that forwarding is on and confirmed with the provider, and that it forwards to the exact `@chatwaymail.com` address. |

When a Chatway tool fails or lacks something you need, offer to report it with `send-feedback`. Show the user the full report first, and send it only if they approve.

## Example prompts

- "Connect my WhatsApp Business number to Chatway."
- "Which messaging channels are connected to my Chatway account?"
- "Set up Instagram and Facebook Messenger in Chatway."
- "Forward my support@ email into Chatway."
