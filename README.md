# Demo with PostgreSQL



## 1. Start Database
```
$docker compose up -d db
$docker compose ps
```

## 2. Create unlogged tables
```
CREATE UNLOGGED TABLE cache_data (
    id serial PRIMARY KEY,
    key text UNIQUE NOT NULL,
    value jsonb,
    inserted_at timestamp);

CREATE INDEX idx_cache_key ON cache_data (key);
```