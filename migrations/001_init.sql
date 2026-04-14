create table customers (
  id bigserial primary key,
  email text not null unique,
  full_name text,
  created_at timestamptz not null default now()
);

create table orders (
  id bigserial primary key,
  customer_id bigint not null references customers(id),
  order_number text not null unique,
  amount_cents integer not null,
  status text not null default 'pending',
  created_at timestamptz not null default now()
);

create index idx_orders_customer_id on orders(customer_id);
