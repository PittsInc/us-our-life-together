begin;
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types) values ('couple-photos','couple-photos',false,10485760,array['image/jpeg','image/png','image/webp']) on conflict (id) do nothing;
create policy couple_photo_read on storage.objects for select to authenticated using (bucket_id='couple-photos' and public.is_couple_member());
create policy couple_photo_insert on storage.objects for insert to authenticated with check (bucket_id='couple-photos' and public.is_couple_member() and (storage.foldername(name))[1]=auth.uid()::text);
create policy couple_photo_delete on storage.objects for delete to authenticated using (bucket_id='couple-photos' and public.is_couple_member() and (storage.foldername(name))[1]=auth.uid()::text);
alter table public.entries add column if not exists photo_path text;
commit;
