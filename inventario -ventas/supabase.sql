create table if not exists public.inversiones (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  nombre text not null,
  invertido numeric(12,2) not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.productos (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  inversion_id uuid not null references public.inversiones(id) on delete cascade,
  codigo text not null,
  nombre text not null,
  cantidad numeric(12,3) not null default 0,
  costo numeric(12,2) not null default 0,
  precio numeric(12,2) not null default 0,
  cantidad_vendida numeric(12,3) not null default 0,
  created_at timestamptz not null default now()
);

alter table public.inversiones enable row level security;
alter table public.productos enable row level security;

create index if not exists productos_inversion_idx on public.productos(inversion_id);
create index if not exists inversiones_user_idx on public.inversiones(user_id);

create policy "Usuarios ven sus inversiones"
  on public.inversiones for select
  using (auth.uid() = user_id);

create policy "Usuarios crean sus inversiones"
  on public.inversiones for insert
  with check (auth.uid() = user_id);

create policy "Usuarios actualizan sus inversiones"
  on public.inversiones for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Usuarios eliminan sus inversiones"
  on public.inversiones for delete
  using (auth.uid() = user_id);

create policy "Usuarios ven sus productos"
  on public.productos for select
  using (auth.uid() = user_id);

create policy "Usuarios crean sus productos"
  on public.productos for insert
  with check (auth.uid() = user_id);

create policy "Usuarios actualizan sus productos"
  on public.productos for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Usuarios eliminan sus productos"
  on public.productos for delete
  using (auth.uid() = user_id);
