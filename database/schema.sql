-- Productos encontrados

create table products (
  id bigint generated always as identity primary key,
  created_at timestamp with time zone default now(),

  product_name text not null,
  marketplace text,
  product_url text,

  current_price numeric,
  previous_price numeric,

  affiliate_link text,

  score integer,
  status text default 'pending'
);

-- Oportunidades detectadas

create table opportunities (
  id bigint generated always as identity primary key,
  created_at timestamp with time zone default now(),

  product_id bigint references products(id),

  recommendation text,
  confidence integer,

  action text,
  notes text
);

-- Contenido generado

create table content_posts (
  id bigint generated always as identity primary key,
  created_at timestamp with time zone default now(),

  product_id bigint references products(id),

  platform text,
  title text,
  description text,

  status text default 'draft'
);

-- Métricas

create table metrics (
  id bigint generated always as identity primary key,
  created_at timestamp with time zone default now(),

  product_id bigint references products(id),

  clicks integer default 0,
  sales integer default 0,

  revenue numeric default 0
);