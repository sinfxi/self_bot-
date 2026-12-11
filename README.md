# FXI Bot Control Center

A Persian RTL Self Bot platform with a public landing site and role-separated owner, admin, manager and user experiences, built on Cloudflare Workers + D1.

## Product scope

This application manages Telegram bots through the official Telegram Bot API. It does not log in as a personal Telegram account and does not automate user sessions.

## Truthful capability boundaries

- Groups appear after the bot receives updates from them; Telegram does not provide a method to enumerate every group a bot belongs to.
- Member records are collected from messages and membership updates. The Bot API cannot return a complete member directory. Administrators can be listed with `getChatAdministrators`.
- Moderation actions require the bot to be an administrator with the relevant permissions.
- Dashboard statistics and audit logs are database-backed, not generated demo data.
- Public site: `/`; owner/admin: `/admin`; managers: `/manager`; registered users: `/app`.
- Public registration creates a restricted user account. Only the owner can create managers and admins; admins can create users.
- All Self Bot data uses `sbp_`-prefixed tables to avoid collisions when sharing an existing D1 database.
- Bot token and panel secrets are Cloudflare Worker secrets and must never be committed.

## Runtime

- Cloudflare Workers
- Cloudflare D1 binding named `DB`
- Worker secrets: `PANEL_PASSWORD`, `SESSION_SECRET`
- Telegram bot token configured only after the panel is deployed.

See `docs/DEPLOYMENT.md` for deployment and Telegram setup.