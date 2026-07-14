create table if not exists ledger_categories (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  color text not null default '#6b8f5a',
  keywords text[] not null default '{}',
  created_at timestamptz not null default now(),
  unique (owner_id, name)
);

create table if not exists ledger_statements (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  filename text not null,
  uploaded_at timestamptz not null default now(),
  transaction_count int not null default 0
);

create table if not exists ledger_transactions (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  statement_id uuid references ledger_statements(id) on delete cascade,
  date date not null,
  description text not null,
  amount numeric(12,2) not null,
  category text not null default 'Uncategorized',
  manual boolean not null default false,
  dedupe_key text not null,
  created_at timestamptz not null default now(),
  unique (owner_id, dedupe_key)
);

create index if not exists ledger_transactions_owner_date_idx on ledger_transactions (owner_id, date desc);
create index if not exists ledger_transactions_owner_category_idx on ledger_transactions (owner_id, category);

alter table ledger_categories enable row level security;
alter table ledger_statements enable row level security;
alter table ledger_transactions enable row level security;

create policy ledger_categories_owner_all on ledger_categories
  for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy ledger_statements_owner_all on ledger_statements
  for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy ledger_transactions_owner_all on ledger_transactions
  for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
