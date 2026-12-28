-- STEP 3: Give people access. Create each user first in
-- Supabase > Authentication > Users > Add user (tick "Auto confirm").

-- Arnav (run first):
insert into profiles(id,name,role)
select id,'Arnav','admin' from auth.users where email='ARNAV_EMAIL_HERE'
on conflict(id) do nothing;

-- Ashima (run later, when you invite her):
-- insert into profiles(id,name,role)
-- select id,'Ashima','partner' from auth.users where email='ASHIMA_EMAIL_HERE'
-- on conflict(id) do nothing;

-- Remove someone's access any time:
-- delete from profiles where name='Ashima';
