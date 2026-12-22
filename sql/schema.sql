create table customers (
    id bigint generated always as identity primary key,
    email text not null unique,
    name text not null,
    hubspot_id text
);

create table tickets(
    id bigint generated always as identity primary key,
    customer_id bigint not null references customers(id),
    subject text not null,
    message text not null,
    status text not null default 'open',
    hubspot_id text,
    created_at timestamptz not null default now()
);

create table error_log(
    id bigint generated always as identity primary key,
    workflow text not null,
    message text not null,
    create_at timestamptz not null default now()
);

alter table customers enable row level security;
alter table tickets enable row level security;
alter table error_logenable row level security;

