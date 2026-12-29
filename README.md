# Nuxt Minimal Starter

Look at the [Nuxt documentation](https://nuxt.com/docs/getting-started/introduction) to learn more.

## Setup

Make sure to install dependencies:

```bash
# npm
npm install

# pnpm
pnpm install

# yarn
yarn install

# bun
bun install
```

## Development Server

Start the development server on `http://localhost:3000`:

```bash
# npm
npm run dev

# pnpm
pnpm dev

# yarn
yarn dev

# bun
bun run dev
```

## Production

Build the application for production:

```bash
# npm
npm run build

# pnpm
pnpm build

# yarn
yarn build

# bun
bun run build
```

Locally preview production build:

```bash
# npm
npm run preview

# pnpm
pnpm preview

# yarn
yarn preview

# bun
bun run preview
```

## Tests

Run the unit tests once with Vitest in Nuxt's runtime environment:

```bash
npm test
```

## Supabase config

Supabase configuration uses `.env` file in the project root.
It requires two variables:
```bash
SUPABASE_URL=https://fake.supabase.co
SUPABASE_PUBLISHABLE_KEY=sb_publishable_fake
```

Natural-language character search on `/server-side-characters` also requires a server-only Google Gemini API key:
```bash
GEMINI_API_KEY=your_gemini_api_key
```
The key is read from private Nuxt runtime config and is never sent to the browser. Deployments using Nuxt's runtime environment-variable mapping can set `NUXT_GEMINI_API_KEY` instead. The search uses the `gemini-3.5-flash-lite` model through the Vercel AI SDK; model access and quotas depend on the Google account and project.

The `POST /api/characters/interpret` endpoint incurs provider cost and is publicly reachable. Configure deployment-level rate limiting (for example, at the CDN, gateway, or hosting platform), set appropriate provider quotas and budget alerts, and monitor usage. Client-side debouncing is only a usability measure and does not protect this endpoint from direct requests.

## Character database

The PostgreSQL import script creates a `character` table matching `ICharacter` in `shared/types/character.ts` and imports the data from `app/assets/marvel_150_characters.json`. With PostgreSQL running and the target database already created, run it from the project root using `psql`:

```bash
psql -d marvel_characters -f import_characters.sql
```

The `alter_ego`, `team_affiliations`, and `abilities` columns use `JSONB` and preserve array order. Missing or JSON-null fields are stored as SQL `NULL`. Re-running the script updates existing rows by `id`. The script uses psql's `\\copy` command to read the source file, so it must be run with `psql` from the project root. If you previously imported into a `characters` table, this script does not migrate or remove that table; it creates and updates `character` separately.

Check out the [deployment documentation](https://nuxt.com/docs/getting-started/deployment) for more information.
