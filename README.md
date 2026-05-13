# mobile-magic

Mobile shop management (Linear **HEA-6**): storefront, admin, inventory, repairs, and GST-ready billing.

## App location

The Next.js application lives in **`mobile-magic/`** (valid npm package name; the parent folder name is not).

```bash
cd mobile-magic
cp .env.example .env.local   # add Supabase URL + anon key
npm install
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

## Database

SQL migrations are in `mobile-magic/supabase/migrations/`. Apply them to your Supabase project (SQL editor or Supabase CLI) before relying on RLS-backed APIs.

## Agent workflow

See `AGENTS.md` at the repository root for Linear-driven development rules.
