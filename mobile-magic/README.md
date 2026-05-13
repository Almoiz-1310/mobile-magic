# Mobile Magic (web app)

Next.js App Router, TypeScript, Tailwind CSS v4, Supabase client, dark/light theme.

## Setup

1. Create a Supabase project and copy **Project URL** and **anon public** key.
2. `cp .env.example .env.local` and paste the values.
3. `npm install` then `npm run dev`.

## Scripts

| Command | Purpose |
|--------|---------|
| `npm run dev` | Local dev server |
| `npm run build` | Production build |
| `npm run start` | Run production build |
| `npm run lint` | ESLint |

## Routes (foundation)

| Path | Notes |
|------|--------|
| `/` | Marketing landing |
| `/shop` | Storefront shell |
| `/admin` | Admin shell |
| `/login` | Auth placeholder |

## Migrations

See `supabase/migrations/`. Policies assume `profiles.role` of `admin` or `staff` for back-office tables; new users get `customer` via trigger.
