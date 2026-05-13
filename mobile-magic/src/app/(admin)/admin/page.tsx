export default function AdminHomePage() {
  return (
    <main className="mx-auto max-w-6xl px-4 py-12 sm:px-6">
      <div className="glass-panel rounded-2xl p-8 sm:p-10">
        <h1 className="text-2xl font-bold tracking-tight">Admin dashboard</h1>
        <p className="mt-3 max-w-2xl text-[color:var(--muted)]">
          Analytics, inventory, sales, billing, and repair queues will live under
          this segment. Protect routes with Supabase session checks and{" "}
          <code className="rounded bg-black/5 px-1.5 py-0.5 text-xs dark:bg-white/10">
            profiles.role
          </code>{" "}
          once auth is enabled.
        </p>
      </div>
    </main>
  );
}
