-- RETOMA: rascunho inicial de schema Supabase/PostgreSQL
-- NÃO executar em produção sem revisão, testes e políticas de segurança.
create extension if not exists pgcrypto;

create table if not exists public.workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null default 'Minha empresa',
  created_at timestamptz not null default now()
);

create table if not exists public.workspace_members (
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'owner' check (role in ('owner','admin','member')),
  created_at timestamptz not null default now(),
  primary key (workspace_id, user_id)
);

create table if not exists public.clients (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  name text not null,
  phone text,
  email text,
  service text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.quotes (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  client_id uuid not null references public.clients(id) on delete restrict,
  title text not null,
  value numeric(12,2) not null default 0 check (value >= 0),
  status text not null default 'pending' check (status in ('pending','sent','won','lost')),
  quote_date date not null default current_date,
  follow_up_date date,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists clients_workspace_idx on public.clients(workspace_id);
create index if not exists quotes_workspace_idx on public.quotes(workspace_id);
create index if not exists quotes_follow_up_idx on public.quotes(workspace_id, follow_up_date);

alter table public.workspaces enable row level security;
alter table public.workspace_members enable row level security;
alter table public.clients enable row level security;
alter table public.quotes enable row level security;

-- Políticas de RLS ainda precisam ser desenhadas e testadas para cada papel.
-- Não habilitar acesso público nem usar service_role no navegador.
