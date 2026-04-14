create schema if not exists demo;

create table if not exists demo.customers (
  id uuid primary key,
  email text not null unique,
  full_name text,
  created_at timestamptz not null default now()
);

create table if not exists demo.orders (
  id uuid primary key,
  customer_id uuid not null references demo.customers(id) on delete cascade,
  order_number text not null unique,
  amount_cents integer not null,
  status text not null default 'pending',
  created_at timestamptz not null default now()
);

create index if not exists idx_orders_customer_id on demo.orders(customer_id);
