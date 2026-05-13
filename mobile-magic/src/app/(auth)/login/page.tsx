import Link from "next/link";

export default function LoginPage() {
  return (
    <main className="mx-auto flex min-h-[calc(100vh-3.5rem)] max-w-md flex-col justify-center px-4 py-12">
      <div className="glass-panel rounded-2xl p-8">
        <h1 className="text-xl font-semibold tracking-tight">Sign in</h1>
        <p className="mt-2 text-sm text-[color:var(--muted)]">
          Supabase Auth (email or OAuth) will be wired here. Add your project
          keys to{" "}
          <code className="rounded bg-black/5 px-1 py-0.5 text-xs dark:bg-white/10">
            .env.local
          </code>{" "}
          from{" "}
          <code className="rounded bg-black/5 px-1 py-0.5 text-xs dark:bg-white/10">
            .env.example
          </code>
          .
        </p>
        <div className="mt-6 flex flex-col gap-3">
          <button
            type="button"
            disabled
            className="rounded-xl bg-[color:var(--accent)] px-4 py-3 text-sm font-semibold text-white opacity-60"
          >
            Continue with email (coming next)
          </button>
          <Link
            href="/"
            className="text-center text-sm font-medium text-[color:var(--muted)] hover:text-[color:var(--foreground)]"
          >
            Back to home
          </Link>
        </div>
      </div>
    </main>
  );
}
