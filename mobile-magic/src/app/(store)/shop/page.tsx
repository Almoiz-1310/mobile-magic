export default function ShopPage() {
  return (
    <main className="mx-auto max-w-6xl px-4 py-12 sm:px-6">
      <div className="glass-panel rounded-2xl p-8 sm:p-10">
        <h1 className="text-2xl font-bold tracking-tight">Storefront</h1>
        <p className="mt-3 max-w-2xl text-[color:var(--muted)]">
          Product listing, search, filters, and cart will connect to Supabase
          here. Apply the SQL migration in{" "}
          <code className="rounded bg-black/5 px-1.5 py-0.5 text-xs dark:bg-white/10">
            supabase/migrations
          </code>{" "}
          to provision tables, then wire RLS and catalog queries.
        </p>
      </div>
    </main>
  );
}
