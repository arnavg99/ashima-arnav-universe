-- STEP 4 (optional): the 8 starter envelopes. Edit the messages inside the website.
insert into open_when_letters(title,body)
select 'Open ' || x, 'Write your message here.'
from unnest(array['when you miss me','when you''re sad','when you''re angry','when you can''t sleep','when you need a hug','when you feel alone','on your birthday','when you need to smile']) x
where not exists (select 1 from open_when_letters);
