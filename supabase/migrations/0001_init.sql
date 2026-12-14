create extension if not exists "pgcrypto";

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);
create table if not exists public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  owner_id uuid not null references auth.users(id),
  created_at timestamptz not null default now()
);
create table if not exists public.organization_members (
  organization_id uuid references public.organizations(id) on delete cascade,
  user_id uuid references auth.users(id) on delete cascade,
  role text not null check (role in ('owner','admin','developer','viewer')),
  primary key (organization_id, user_id)
);
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid references public.organizations(id) on delete cascade,
  name text not null,
  description text,
  status text not null default 'idea',
  created_by uuid not null references auth.users(id),
  created_at timestamptz not null default now()
);
create table if not exists public.project_members (
  project_id uuid references public.projects(id) on delete cascade,
  user_id uuid references auth.users(id) on delete cascade,
  role text not null check (role in ('owner','admin','developer','viewer')),
  primary key (project_id, user_id)
);
create table if not exists public.agents (
  id uuid primary key default gen_random_uuid(),
  project_id uuid references public.projects(id) on delete cascade,
  name text not null,
  role text not null,
  status text not null default 'idle',
  config jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  project_id uuid references public.projects(id) on delete cascade,
  agent_id uuid references public.agents(id) on delete set null,
  title text not null,
  status text not null default 'pending',
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create table if not exists public.api_credentials (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  provider text not null,
  label text not null,
  encrypted_secret text not null,
  status text not null default 'unverified',
  created_at timestamptz not null default now()
);
create table if not exists public.audit_logs (
  id bigserial primary key,
  actor_id uuid references auth.users(id),
  action text not null,
  resource_type text,
  resource_id text,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.organizations enable row level security;
alter table public.organization_members enable row level security;
alter table public.projects enable row level security;
alter table public.project_members enable row level security;
alter table public.agents enable row level security;
alter table public.tasks enable row level security;
alter table public.api_credentials enable row level security;
alter table public.audit_logs enable row level security;

create policy "profiles self read" on public.profiles for select using (auth.uid() = id);
create policy "profiles self update" on public.profiles for update using (auth.uid() = id);
create policy "org owner all" on public.organizations for all using (auth.uid() = owner_id);
create policy "members read own" on public.organization_members for select using (auth.uid() = user_id);
create policy "projects read members" on public.projects for select using (
  exists (select 1 from public.project_members pm where pm.project_id = id and pm.user_id = auth.uid())
  or auth.uid() = created_by
);
create policy "projects insert own" on public.projects for insert with check (auth.uid() = created_by);
create policy "agents read project members" on public.agents for select using (
  exists (select 1 from public.project_members pm where pm.project_id = agents.project_id and pm.user_id = auth.uid())
);
create policy "tasks read project members" on public.tasks for select using (
  exists (select 1 from public.project_members pm where pm.project_id = tasks.project_id and pm.user_id = auth.uid())
);
create policy "credentials owner only" on public.api_credentials for all using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create policy "audit read owner" on public.audit_logs for select using (auth.uid() = actor_id);
