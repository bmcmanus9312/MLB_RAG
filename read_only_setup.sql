-- Creates rag_read_only role for db searches
CREATE ROLE rag_read_only LOGIN;
\password rag_read_only

GRANT USAGE ON SCHEMA lahman to rag_read_only;
GRANT SELECT ON ALL TABLES IN SCHEMA lahman TO rag_read_only;
ALTER DEFAULT PRIVILEGES IN SCHEMA lahman GRANT SELECT ON TABLES TO rag_read_only;

ALTER ROLE rag_read_only SET default_transaction_read_only = on;
ALTER ROLE rag_read_only SET statement_timeout = '5s';
ALTER ROLE rag_read_only SET search_path = lahman;