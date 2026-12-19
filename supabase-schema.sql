-- Mi Día: datos privados por persona.
-- Ejecutar una sola vez en el SQL Editor del proyecto Supabase personal.
create table if not exists public.mi_dia_items (
  owner_id uuid not null references auth.users(id) on delete cascade,
  collection text not null check (collection in ('tareas','cuentas','movs','comidas','mensajes','perfil')),
  item_id text not null,
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (owner_id, collection, item_id)
);

alter table public.mi_dia_items enable row level security;

create policy "Cada persona ve solo sus datos"
on public.mi_dia_items for select to authenticated
using ((select auth.uid()) = owner_id);

create policy "Cada persona crea solo sus datos"
on public.mi_dia_items for insert to authenticated
with check ((select auth.uid()) = owner_id);

create policy "Cada persona actualiza solo sus datos"
on public.mi_dia_items for update to authenticated
using ((select auth.uid()) = owner_id)
with check ((select auth.uid()) = owner_id);

create policy "Cada persona elimina solo sus datos"
on public.mi_dia_items for delete to authenticated
using ((select auth.uid()) = owner_id);

alter table public.mi_dia_items replica identity full;
alter publication supabase_realtime add table public.mi_dia_items;
