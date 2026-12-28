-- STEP 1: Tables + Row Level Security. Safe to run more than once.

create table if not exists profiles(
  id uuid primary key references auth.users on delete cascade,
  name text not null,
  role text not null default 'partner'
);

create or replace function is_member() returns boolean
language sql security definer stable set search_path=public
as $$ select exists(select 1 from profiles where id=auth.uid()) $$;

do $$ declare t text; begin
  foreach t in array array['memories','voice_notes','letters','open_when_letters','timeline_events','songs'] loop
    execute format('create table if not exists %I(
      id uuid primary key default gen_random_uuid(),
      created_by uuid default auth.uid(),
      created_at timestamptz default now(),
      title text not null, body text, date date,
      category text, tags text, location text)', t);
  end loop;
end $$;

alter table voice_notes add column if not exists duration int;
alter table letters     add column if not exists is_draft boolean not null default false;
alter table songs       add column if not exists artist text;
alter table songs       add column if not exists link text;

create table if not exists media_files(
  id uuid primary key default gen_random_uuid(),
  parent_type text not null, parent_id uuid not null,
  path text not null, mime text, created_at timestamptz default now());

create table if not exists favourites(
  user_id uuid default auth.uid(), item_type text, item_id uuid,
  primary key(user_id,item_type,item_id));

create index if not exists media_parent_idx on media_files(parent_type,parent_id);

-- ---------- Row Level Security ----------
alter table profiles enable row level security;
drop policy if exists read_profiles on profiles;
create policy read_profiles on profiles for select to authenticated using (is_member());

do $$ declare t text; begin
  foreach t in array array['memories','voice_notes','open_when_letters','timeline_events','songs','media_files'] loop
    execute format('alter table %I enable row level security', t);
    execute format('drop policy if exists members on %I', t);
    execute format('create policy members on %I for all to authenticated using (is_member()) with check (is_member())', t);
  end loop;
end $$;

-- Letters: a draft is visible only to the person who wrote it
alter table letters enable row level security;
drop policy if exists members on letters;
create policy members on letters for all to authenticated
  using (is_member() and (not is_draft or created_by=auth.uid()))
  with check (is_member() and (not is_draft or created_by=auth.uid()));

alter table favourites enable row level security;
drop policy if exists own on favourites;
create policy own on favourites for all to authenticated
  using (is_member() and user_id=auth.uid())
  with check (is_member() and user_id=auth.uid());
