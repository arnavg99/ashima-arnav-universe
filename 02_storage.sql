-- STEP 2: Private bucket for photos, videos and voice notes.
insert into storage.buckets(id,name,public,file_size_limit)
values('universe','universe',false,52428800)   -- 50 MB per file
on conflict(id) do update set public=false, file_size_limit=excluded.file_size_limit;

drop policy if exists universe_members on storage.objects;
create policy universe_members on storage.objects for all to authenticated
  using (bucket_id='universe' and is_member())
  with check (bucket_id='universe' and is_member());
