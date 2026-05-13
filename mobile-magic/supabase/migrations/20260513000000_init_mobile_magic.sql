-- Mobile Magic initial schema (PostgreSQL / Supabase)
-- Apply with: supabase db push / migration runner, or SQL editor in dashboard.

-- -----------------------------------------------------------------------------
-- Profiles (1:1 with auth.users)
-- -----------------------------------------------------------------------------
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text,
  role text not null default 'customer'
    check (role in ('admin', 'staff', 'customer')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists profiles_role_idx on public.profiles (role);

-- -----------------------------------------------------------------------------
-- Products & stock
-- -----------------------------------------------------------------------------
create table if not exists public.products (
  id uuid primary key default gen_random_uuid (),
  sku text not null unique,
  name text not null,
  description text,
  price_cents integer not null check (price_cents >= 0),
  gst_rate_percent numeric(5, 2) not null default 18
    check (gst_rate_percent >= 0 and gst_rate_percent <= 100),
  image_path text,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.inventory_levels (
  product_id uuid not null references public.products (id) on delete cascade,
  quantity integer not null default 0 check (quantity >= 0),
  updated_at timestamptz not null default now(),
  primary key (product_id)
);

create index if not exists products_active_idx on public.products (is_active);

-- -----------------------------------------------------------------------------
-- Customers (shop / walk-in)
-- -----------------------------------------------------------------------------
create table if not exists public.customers (
  id uuid primary key default gen_random_uuid (),
  email text,
  phone text,
  full_name text not null,
  gstin text,
  billing_address jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists customers_email_idx on public.customers (email);
create index if not exists customers_phone_idx on public.customers (phone);

-- -----------------------------------------------------------------------------
-- Orders & line items
-- -----------------------------------------------------------------------------
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid (),
  customer_id uuid references public.customers (id) on delete set null,
  status text not null default 'draft'
    check (status in ('draft', 'pending_payment', 'paid', 'fulfilled', 'cancelled')),
  currency text not null default 'INR',
  subtotal_cents integer not null default 0 check (subtotal_cents >= 0),
  gst_total_cents integer not null default 0 check (gst_total_cents >= 0),
  total_cents integer not null default 0 check (total_cents >= 0),
  placed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid (),
  order_id uuid not null references public.orders (id) on delete cascade,
  product_id uuid not null references public.products (id),
  quantity integer not null check (quantity > 0),
  unit_price_cents integer not null check (unit_price_cents >= 0),
  gst_rate_percent numeric(5, 2) not null,
  line_subtotal_cents integer not null,
  line_gst_cents integer not null,
  created_at timestamptz not null default now()
);

create index if not exists order_items_order_idx on public.order_items (order_id);

-- -----------------------------------------------------------------------------
-- GST invoices (snapshot per order)
-- -----------------------------------------------------------------------------
create table if not exists public.invoices (
  id uuid primary key default gen_random_uuid (),
  order_id uuid not null references public.orders (id) on delete restrict,
  invoice_number text not null unique,
  customer_snapshot jsonb not null,
  lines_snapshot jsonb not null,
  subtotal_cents integer not null,
  cgst_cents integer not null default 0,
  sgst_cents integer not null default 0,
  igst_cents integer not null default 0,
  total_cents integer not null,
  issued_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

create index if not exists invoices_order_idx on public.invoices (order_id);

-- -----------------------------------------------------------------------------
-- Repairs
-- -----------------------------------------------------------------------------
create table if not exists public.repairs (
  id uuid primary key default gen_random_uuid (),
  customer_id uuid references public.customers (id) on delete set null,
  device_model text not null,
  imei text,
  issue_description text not null,
  status text not null default 'received'
    check (status in ('received', 'diagnosing', 'in_repair', 'ready', 'closed')),
  estimated_cost_cents integer check (estimated_cost_cents is null or estimated_cost_cents >= 0),
  actual_cost_cents integer check (actual_cost_cents is null or actual_cost_cents >= 0),
  received_at timestamptz not null default now(),
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists repairs_status_idx on public.repairs (status);

-- -----------------------------------------------------------------------------
-- Row level security (baseline — tighten per environment)
-- -----------------------------------------------------------------------------
alter table public.profiles enable row level security;
alter table public.products enable row level security;
alter table public.inventory_levels enable row level security;
alter table public.customers enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
alter table public.invoices enable row level security;
alter table public.repairs enable row level security;

-- Products: public read for active catalog; writes restricted to staff (placeholder)
create policy "products_select_active"
  on public.products for select
  using (is_active = true);

create policy "products_all_staff"
  on public.products for all
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  );

-- Inventory visible to staff; customers use storefront policies later
create policy "inventory_staff"
  on public.inventory_levels for all
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  );

-- Profiles: users manage own row
create policy "profiles_self_select"
  on public.profiles for select
  using (auth.uid() = id);

create policy "profiles_self_update"
  on public.profiles for update
  using (auth.uid() = id);

create policy "profiles_self_insert"
  on public.profiles for insert
  with check (auth.uid() = id);

-- Customers / orders / items / invoices / repairs: staff full access (MVP)
create policy "customers_staff_all"
  on public.customers for all
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  );

create policy "orders_staff_all"
  on public.orders for all
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  );

create policy "order_items_staff_all"
  on public.order_items for all
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  );

create policy "invoices_staff_all"
  on public.invoices for all
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  );

create policy "repairs_staff_all"
  on public.repairs for all
  using (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  )
  with check (
    exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role in ('admin', 'staff')
    )
  );

-- -----------------------------------------------------------------------------
-- New user → profile row (default customer)
-- -----------------------------------------------------------------------------
create or replace function public.handle_new_user ()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, full_name, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    'customer'
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
