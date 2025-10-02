CREATE UNLOGGED TABLE cache_data (
    id serial PRIMARY KEY,
    key text UNIQUE NOT NULL,
    value jsonb,
    created_at timestamp);

CREATE INDEX idx_cache_key ON cache_data (key);


CREATE OR REPLACE PROCEDURE expire_rows (retention_period INTERVAL) AS
$$
BEGIN
    DELETE FROM cache_data
    WHERE created_at < NOW() - retention_period;

    COMMIT;
END;
$$ LANGUAGE plpgsql;

CALL expire_rows('60 minutes');


CREATE EXTENSION pg_cron;
SELECT cron.schedule('0 * * * *', $$CALL expire_rows('1 hour');$$);