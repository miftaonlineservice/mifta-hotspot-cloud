
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS tenants (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  plan TEXT DEFAULT 'free',
  status TEXT DEFAULT 'active',
  created_at INTEGER DEFAULT (unixepoch())
);

CREATE TABLE IF NOT EXISTS admins (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  username TEXT NOT NULL,
  password_hash TEXT NOT NULL,
  role TEXT DEFAULT 'admin',
  created_at INTEGER DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id) REFERENCES tenants(id),
  UNIQUE (tenant_id, username)
);

CREATE TABLE IF NOT EXISTS resellers (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  name TEXT NOT NULL,
  username TEXT NOT NULL,
  status TEXT DEFAULT 'active',
  balance REAL DEFAULT 0,
  created_at INTEGER DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id) REFERENCES tenants(id),
  UNIQUE (tenant_id, username)
);

CREATE TABLE IF NOT EXISTS routers (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  reseller_id TEXT,
  name TEXT NOT NULL,
  router_type TEXT DEFAULT 'openwrt',
  identity TEXT,
  status TEXT DEFAULT 'offline',
  last_seen INTEGER,
  created_at INTEGER DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id) REFERENCES tenants(id),
  FOREIGN KEY (reseller_id) REFERENCES resellers(id)
);

CREATE TABLE IF NOT EXISTS packages (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  name TEXT NOT NULL,
  duration_hours INTEGER NOT NULL,
  speed_limit TEXT,
  price REAL DEFAULT 0,
  status TEXT DEFAULT 'active',
  created_at INTEGER DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id) REFERENCES tenants(id)
);

CREATE TABLE IF NOT EXISTS vouchers (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  reseller_id TEXT,
  router_id TEXT,
  package_id TEXT,
  username TEXT NOT NULL,
  password TEXT NOT NULL,
  status TEXT DEFAULT 'unused',
  expires_at INTEGER,
  created_at INTEGER DEFAULT (unixepoch()),
  FOREIGN KEY (tenant_id) REFERENCES tenants(id),
  FOREIGN KEY (reseller_id) REFERENCES resellers(id),
  FOREIGN KEY (router_id) REFERENCES routers(id),
  FOREIGN KEY (package_id) REFERENCES packages(id),
  UNIQUE (tenant_id, username)
);

CREATE TABLE IF NOT EXISTS sessions (
  id TEXT PRIMARY KEY,
  tenant_id TEXT NOT NULL,
  router_id TEXT,
  voucher_id TEXT,
  client_mac TEXT,
  ip_address TEXT,
  started_at INTEGER DEFAULT (unixepoch()),
  ended_at INTEGER,
  status TEXT DEFAULT 'active',
  FOREIGN KEY (tenant_id) REFERENCES tenants(id),
  FOREIGN KEY (router_id) REFERENCES routers(id),
  FOREIGN KEY (voucher_id) REFERENCES vouchers(id)
);

CREATE INDEX IF NOT EXISTS idx_routers_tenant
ON routers(tenant_id);

CREATE INDEX IF NOT EXISTS idx_vouchers_tenant
ON vouchers(tenant_id);

CREATE INDEX IF NOT EXISTS idx_sessions_tenant
ON sessions(tenant_id);

CREATE INDEX IF NOT EXISTS idx_sessions_status
ON sessions(status);
