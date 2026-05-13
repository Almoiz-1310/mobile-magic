import Link from "next/link";

export default function HomePage() {
  return (
    <main className="mx-auto max-w-6xl px-4 py-16 sm:px-6 sm:py-24">
      <div className="mx-auto max-w-3xl text-center">
        <p className="text-sm font-medium uppercase tracking-widest text-[color:var(--accent)]">
          HEA-6 · Mobile Magic
        </p>
        <h1 className="mt-4 text-4xl font-bold tracking-tight text-balance sm:text-5xl">
          Run your mobile shop from one premium workspace
        </h1>
        <p className="mt-6 text-lg text-[color:var(--muted)] text-pretty">
          Storefront, admin dashboard, inventory, repairs, customers, and
          GST-friendly invoicing—built on Next.js and Supabase with a responsive,
          glass-style UI and dark mode.
        </p>
        <div className="mt-10 flex flex-wrap items-center justify-center gap-4">
          <Link
            href="/shop"
            className="rounded-xl bg-[color:var(--accent)] px-6 py-3 text-sm font-semibold text-white shadow-lg shadow-sky-500/25 transition hover:opacity-90"
          >
            Browse shop
          </Link>
          <Link
            href="/admin"
            className="glass-panel rounded-xl px-6 py-3 text-sm font-semibold text-[color:var(--foreground)] transition hover:bg-white/10"
          >
            Open admin
          </Link>
        </div>
      </div>

      <ul className="mx-auto mt-20 grid max-w-4xl gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {[
          "Auth & roles",
          "Inventory & products",
          "Cart & checkout",
          "GST invoices",
          "Repair tracking",
          "Analytics",
        ].map((title) => (
          <li key={title} className="glass-panel rounded-2xl p-5 text-left">
            <span className="text-sm font-semibold text-[color:var(--foreground)]">
              {title}
            </span>
            <p className="mt-2 text-sm text-[color:var(--muted)]">
              Foundation routes and database schema are wired; domain flows will
              ship in vertical slices.
            </p>
          </li>
        ))}
      </ul>
    </main>
  );
}
