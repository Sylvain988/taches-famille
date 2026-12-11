-- Verrou : plus personne ne peut effacer une ligne ou une photo depuis l'application ou le lien.
-- Seule exception : le bouton « Annuler » juste après un cochage (2 minutes maximum).
-- Sylvain peut toujours effacer depuis Supabase > Table Editor > log.
drop policy if exists "famille efface" on public.log;
create policy "famille efface" on public.log for delete to anon using (created_at > now() - interval '2 minutes');
drop policy if exists "famille photos efface" on storage.objects;
