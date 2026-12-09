-- Application « Enfants de Elodie Sylvain » : à coller dans Supabase > SQL Editor > New query, puis Run.

create table if not exists public.log (
  id uuid primary key default gen_random_uuid(),
  type text not null check (type in ('done','skip')),
  task text not null,
  "by" text,
  expected text,
  at bigint not null,
  day text not null,
  photo text,
  created_at timestamptz not null default now()
);
create index if not exists log_at_idx on public.log (at desc);
alter table public.log enable row level security;

drop policy if exists "famille lit" on public.log;
drop policy if exists "famille ajoute" on public.log;
drop policy if exists "famille efface" on public.log;
create policy "famille lit" on public.log for select to anon using (true);
create policy "famille ajoute" on public.log for insert to anon with check (true);
create policy "famille efface" on public.log for delete to anon using (true);

alter publication supabase_realtime add table public.log;

-- Photos de preuve et photo de famille : dossier privé (pas d'accès public direct)
insert into storage.buckets (id, name, public) values ('preuves', 'preuves', false)
on conflict (id) do nothing;

drop policy if exists "famille photos lit" on storage.objects;
drop policy if exists "famille photos ajoute" on storage.objects;
drop policy if exists "famille photos efface" on storage.objects;
create policy "famille photos lit" on storage.objects for select to anon using (bucket_id = 'preuves');
create policy "famille photos ajoute" on storage.objects for insert to anon with check (bucket_id = 'preuves');
create policy "famille photos efface" on storage.objects for delete to anon using (bucket_id = 'preuves');
