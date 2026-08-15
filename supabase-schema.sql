-- Run this once in the Supabase SQL editor (Project → SQL Editor → New query)
-- to create the table the "Right Now" notes are stored in.

create table notes (
  id bigint generated always as identity primary key,
  date date not null,
  text text not null,
  created_at timestamptz not null default now()
);

alter table notes enable row level security;

-- Public site needs to read notes with no login (anyone visiting the page).
create policy "Anyone can read notes"
  on notes for select
  using (true);

-- admin.html writes with the anon key too — the passphrase in admin.html is
-- a soft deterrent only (same as before), not real access control. Anyone
-- who has the anon key (visible in js/config.js, publicly readable) could
-- technically insert/delete rows directly against the API. Fine for a
-- personal site; do not put anything sensitive in this table.
create policy "Anyone can add notes"
  on notes for insert
  with check (true);

create policy "Anyone can delete notes"
  on notes for delete
  using (true);
