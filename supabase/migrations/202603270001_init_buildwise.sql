-- BuildWise: base schema for Day 1

create extension if not exists "pgcrypto";

create table if not exists users (
    id uuid primary key default gen_random_uuid(),
    auth_user_id uuid unique not null,
    full_name text,
    email text unique not null,
    created_at timestamptz not null default now()
);

create table if not exists projects (
    id uuid primary key default gen_random_uuid(),
    user_id uuid not null references users(id) on delete cascade,
    name text not null,
    total_budget numeric(14,2) not null check (total_budget >= 0),
    start_date date,
    end_date date,
    created_at timestamptz not null default now()
);

create table if not exists phases (
    id uuid primary key default gen_random_uuid(),
    project_id uuid not null references projects(id) on delete cascade,
    name text not null,
    allocation numeric(14,2) not null check (allocation >= 0),
    sort_order integer not null default 0,
    created_at timestamptz not null default now(),
    unique(project_id, name)
);

create table if not exists categories (
    id uuid primary key default gen_random_uuid(),
    name text not null unique,
    created_at timestamptz not null default now()
);

create table if not exists expenses (
    id uuid primary key default gen_random_uuid(),
    project_id uuid not null references projects(id) on delete cascade,
    phase_id uuid not null references phases(id) on delete restrict,
    category_id uuid not null references categories(id) on delete restrict,
    title text not null,
    amount numeric(14,2) not null check (amount > 0),
    vendor text,
    expense_date date not null,
    notes text,
    bill_url text,
    created_at timestamptz not null default now()
);

create index if not exists idx_projects_user_id on projects(user_id);
create index if not exists idx_phases_project_id on phases(project_id);
create index if not exists idx_expenses_project_id on expenses(project_id);
create index if not exists idx_expenses_phase_id on expenses(phase_id);
create index if not exists idx_expenses_category_id on expenses(category_id);
create index if not exists idx_expenses_date on expenses(expense_date);

insert into categories (name)
values ('Materials'), ('Labor'), ('Equipment'), ('Permits'), ('Transport'), ('Misc')
on conflict (name) do nothing;
