\set ON_ERROR_STOP on

BEGIN;

CREATE TEMP TABLE character_import_lines (
  line_number bigint GENERATED ALWAYS AS IDENTITY,
  json_line text
) ON COMMIT DROP;

\copy character_import_lines (json_line) FROM 'app/assets/marvel_150_characters.json' WITH (FORMAT csv, DELIMITER E'\x01', QUOTE E'\x02', ESCAPE E'\x02')

CREATE TABLE IF NOT EXISTS character (
  id TEXT PRIMARY KEY NOT NULL,
  name TEXT,
  alter_ego JSONB,
  species TEXT,
  team_affiliations JSONB,
  abilities JSONB,
  alignment TEXT,
  source_url TEXT
);

INSERT INTO character (
  id,
  name,
  alter_ego,
  species,
  team_affiliations,
  abilities,
  alignment,
  source_url
)
SELECT
  entry->>'id',
  entry->>'name',
  CASE WHEN entry->'alterEgo' IS NULL OR entry->'alterEgo' = 'null'::jsonb THEN NULL ELSE entry->'alterEgo' END,
  entry->>'species',
  CASE WHEN entry->'teamAffiliations' IS NULL OR entry->'teamAffiliations' = 'null'::jsonb THEN NULL ELSE entry->'teamAffiliations' END,
  CASE WHEN entry->'abilities' IS NULL OR entry->'abilities' = 'null'::jsonb THEN NULL ELSE entry->'abilities' END,
  entry->>'alignment',
  entry->>'sourceUrl'
FROM (
  SELECT jsonb_array_elements(
    string_agg(json_line, E'\n' ORDER BY line_number)::jsonb
  ) AS entry
  FROM character_import_lines
) AS imported
WHERE jsonb_typeof(entry) = 'object'
ON CONFLICT(id) DO UPDATE SET
  name = excluded.name,
  alter_ego = excluded.alter_ego,
  species = excluded.species,
  team_affiliations = excluded.team_affiliations,
  abilities = excluded.abilities,
  alignment = excluded.alignment,
  source_url = excluded.source_url;

COMMIT;