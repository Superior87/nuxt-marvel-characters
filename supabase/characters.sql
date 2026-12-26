alter table public."character" enable row level security;

revoke all on public."character" from anon;
grant select on public."character" to anon;

drop policy if exists "public_read_characters" on public."character";
create policy "public_read_characters"
on public."character"
for select
to anon
using (true);
