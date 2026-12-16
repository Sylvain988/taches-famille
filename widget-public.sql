-- Widget « À qui le tour » : à coller dans Supabase > SQL Editor > New query, puis Run.
-- Crée un petit dossier public « widget » où l'application dépose un résumé (prénoms, tours, points, cagnottes).
-- Aucune photo n'y va : les photos de preuve restent dans le dossier privé « preuves ».
insert into storage.buckets (id, name, public) values ('widget', 'widget', true)
on conflict (id) do update set public = true;

drop policy if exists "widget lit" on storage.objects;
drop policy if exists "widget ajoute" on storage.objects;
drop policy if exists "widget modifie" on storage.objects;
create policy "widget lit" on storage.objects for select to anon using (bucket_id = 'widget');
create policy "widget ajoute" on storage.objects for insert to anon with check (bucket_id = 'widget');
create policy "widget modifie" on storage.objects for update to anon using (bucket_id = 'widget') with check (bucket_id = 'widget');
