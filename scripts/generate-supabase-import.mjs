import { readFileSync, writeFileSync } from 'node:fs'

const sourcePath = 'app/assets/marvel_150_characters.json'
const outputPath = 'supabase/import_characters.sql'
const rows = JSON.parse(readFileSync(sourcePath, 'utf8'))
const json = JSON.stringify(rows, null, 2)

if (json.includes('$json$')) {
  throw new Error('Character JSON contains the SQL delimiter')
}

const sql = `begin;

create table if not exists public."character" (
  id text primary key not null,
  name text,
  alter_ego jsonb,
  species text,
  team_affiliations jsonb,
  abilities jsonb,
  alignment text,
  source_url text
);

insert into public."character" (
  id,
  name,
  alter_ego,
  species,
  team_affiliations,
  abilities,
  alignment,
  source_url
)
select
  entry->>'id',
  entry->>'name',
  case when entry->'alterEgo' is null or entry->'alterEgo' = 'null'::jsonb then null else entry->'alterEgo' end,
  entry->>'species',
  case when entry->'teamAffiliations' is null or entry->'teamAffiliations' = 'null'::jsonb then null else entry->'teamAffiliations' end,
  case when entry->'abilities' is null or entry->'abilities' = 'null'::jsonb then null else entry->'abilities' end,
  entry->>'alignment',
  entry->>'sourceUrl'
from jsonb_array_elements(($json$
${json}
$json$)::jsonb) as imported(entry)
where jsonb_typeof(entry) = 'object'
on conflict (id) do update set
  name = excluded.name,
  alter_ego = excluded.alter_ego,
  species = excluded.species,
  team_affiliations = excluded.team_affiliations,
  abilities = excluded.abilities,
  alignment = excluded.alignment,
  source_url = excluded.source_url;

commit;
`

writeFileSync(outputPath, sql)
console.log(`Wrote ${outputPath} (${sql.length} bytes)`)
