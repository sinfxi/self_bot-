# Deployment

## 1. D1
Use the D1 database configured in `wrangler.toml`. This project uses `sbp_`-prefixed tables so it can safely share the existing `sina_fxi` database without modifying other applications' tables. Apply `schema.sql` using Wrangler:

```bash
npx wrangler d1 execute sina_fxi --remote --file=./schema.sql
```

The account currently has ten D1 databases, so a new database may be blocked by the account limit. Do not delete an existing database to make room without confirming that it is safe to remove. If reusing an existing empty database, update `database_name` and `database_id` in `wrangler.toml`.

## 2. Secrets
Set these Worker secrets; never put them in Git:

```bash
npx wrangler secret put PANEL_PASSWORD
npx wrangler secret put SESSION_SECRET
npx wrangler secret put BOT_TOKEN
npx wrangler secret put WEBHOOK_SECRET
``

Use a long, unique panel password and a random SESSION_SECRET / WEBHOOK_SECRET. The bot token is obtained from BotFather.

## 3. Deploy

```bash
npx wrangler deploy
``

Open `/` for the public site. Sign in at `/panel` with the owner password (`PANEL_PASSWORD`); the owner is redirected to `/admin`. Registered users enter `/app`, and managers enter `/manager`. Then open **Connection settings** in the admin panel, enter the token for `@FXI_HAMEKAR_bot`, and press **Verify token and activate bot**. The app validates the bot username, encrypts the token, creates a webhook secret, calls `setWebhook`, and checks `getWebhookInfo`. The server calls `getMe` and registers the Telegram webhook to `/telegram/webhook`.

## 4. Telegram permissions
Add the bot to the target groups and promote it to administrator with only the permissions it needs (delete messages, restrict members, ban users, invite users if welcome verification is enabled). Disable Group Privacy in BotFather if the moderation rules need to inspect ordinary group messages. Telegram may otherwise send only commands, replies, and other limited updates.

## Telegram Bot API limitations
- The Bot API cannot enumerate every group the bot belongs to.
- The Bot API cannot fetch a complete member directory. This app records users seen in updates and can fetch group administrators.
- Actions fail visibly if the bot lacks the required admin permission.
- The dashboard only displays persisted events and counts; it does not fabricate historical data.
