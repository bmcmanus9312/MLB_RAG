-- Load Wiki articles from collect_wiki.py and splits them into searchable chunks
-- Run from the RAG folder as postgres (after the PATH line):
--   psql -U postgres -d baseball_rag -f load_wiki.sql
-- Rerun drops and rebuilds wiki schema only, safe to rebuild as needed

\set ON_ERROR_STOP on
BEGIN;

DROP SCHEMA IF EXISTS wiki CASCADE;
CREATE SCHEMA wiki;

-- One row per article, collects from data/wiki/articles.csv
CREATE TABLE wiki.articles (
    playerid text PRIMARY KEY,
    title    text NOT NULL,
    url      text NOT NULL,
    text     text NOT NULL
);

\copy wiki.articles FROM 'data/wiki/articles.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- One row per section or subsection: articles are split on "== Heading ==" lines
--    tsv is the full-text search index
-- Priority Ordering (High to Low): Words in the Title (A), Section Heading (B), Text (C)
CREATE TABLE wiki.chunks (
    chunk_id int GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    playerid text NOT NULL REFERENCES wiki.articles,
    title    text NOT NULL,
    section  text NOT NULL,
    url      text NOT NULL,
    chunk    text NOT NULL,
    tsv      tsvector GENERATED ALWAYS AS (
                 setweight(to_tsvector('english', title), 'A') ||
                 setweight(to_tsvector('english', section), 'B') ||
                 setweight(to_tsvector('english', chunk), 'C')) STORED
);

-- Adds heading to intro (originally missing one), so now each piece starts with its heading line
-- (ex. "Early life ==") followed by text.
-- Pieces that are only a heading (section starting straight with a subsection) are skipped
INSERT INTO wiki.chunks (playerid, title, section, url, chunk)
SELECT a.playerid,
       a.title,
       rtrim(split_part(part, E'\n', 1), ' ='),     -- heading line without the = signs
       a.url,
       btrim(substr(part, strpos(part, E'\n') + 1), E' \n')  -- everything after the heading line
FROM wiki.articles AS a,
     regexp_split_to_table(E'\n== Introduction ==\n' || a.text, E'\n==+ ') AS part
WHERE strpos(part, E'\n') > 0
  AND btrim(substr(part, strpos(part, E'\n') + 1), E' \n') <> '';  -- btrim strips line breaks too; trim() only strips spaces

CREATE INDEX ON wiki.chunks USING gin (tsv);
CREATE INDEX ON wiki.chunks (playerid);
ANALYZE wiki.articles;
ANALYZE wiki.chunks;

-- Regrants read-only permissions on each run when schema is rebuilt
GRANT USAGE ON SCHEMA wiki TO rag_read_only;
GRANT SELECT ON ALL TABLES IN SCHEMA wiki TO rag_read_only;

COMMIT;

-- Data Integrity Checks: expect 281 articles and ~3k chunks, also runs a sample search
SELECT (SELECT count(*) FROM wiki.articles) AS articles,
       (SELECT count(*) FROM wiki.chunks)   AS chunks;

SELECT title, section, round(ts_rank(tsv, q)::numeric, 3) AS rank
FROM wiki.chunks, websearch_to_tsquery('english', 'Clemente plane crash') AS q
WHERE tsv @@ q
ORDER BY rank DESC
LIMIT 3;
