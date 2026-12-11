PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS sbp_chats (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  username TEXT,
  type TEXT NOT NULL,
  active INTEGER NOT NULL DEFAULT 1,
  member_count INTEGER NOT NULL DEFAULT 0,
  message_count INTEGER NOT NULL DEFAULT 0,
  last_seen_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS sbp_users (
  id TEXT PRIMARY KEY,
  username TEXT,
  first_name TEXT,
  last_name TEXT,
  updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS sbp_chat_members (
  chat_id TEXT NOT NULL,
  user_id TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'member',
  warnings INTEGER NOT NULL DEFAULT 0,
  last_message_at TEXT,
  updated_at TEXT NOT NULL,
  PRIMARY KEY (chat_id, user_id)
);

CREATE TABLE IF NOT EXISTS sbp_group_rules (
  chat_id TEXT PRIMARY KEY,
  rules_json TEXT NOT NULL DEFAULT '{}',
  updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS sbp_messages (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  chat_id TEXT NOT NULL,
  user_id TEXT,
  text TEXT,
  content_hash TEXT,
  created_at TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_sbp_messages_chat_time ON sbp_messages(chat_id, created_at);
CREATE INDEX IF NOT EXISTS idx_sbp_messages_user_time ON sbp_messages(chat_id, user_id, created_at);

CREATE TABLE IF NOT EXISTS sbp_events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  type TEXT NOT NULL,
  chat_id TEXT,
  user_id TEXT,
  detail TEXT NOT NULL,
  created_at TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_sbp_events_created ON sbp_events(created_at DESC);

CREATE TABLE IF NOT EXISTS sbp_bot_meta (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL,
  updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS sbp_login_attempts (
  ip TEXT PRIMARY KEY,
  attempts INTEGER NOT NULL DEFAULT 0,
  window_start TEXT NOT NULL,
  locked_until TEXT
);


-- Platform accounts are separate from Telegram users collected from updates.
CREATE TABLE IF NOT EXISTS sbp_accounts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  display_name TEXT NOT NULL,
  password_hash TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'user' CHECK (role IN ('admin','manager','user')),
  active INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL,
  last_login_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_sbp_accounts_role ON sbp_accounts(role, active);


CREATE TABLE IF NOT EXISTS sbp_processed_updates (
  update_id INTEGER PRIMARY KEY,
  processed_at TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_sbp_processed_updates_time ON sbp_processed_updates(processed_at);


CREATE TABLE IF NOT EXISTS sbp_settings (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL,
  updated_at TEXT NOT NULL
);
