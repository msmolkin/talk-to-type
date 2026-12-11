create table notes (id bigint generated always as identity primary key, text text not null, created_at timestamptz default now());
alter table notes enable row level security;
create policy "anyone can insert" on notes for insert to anon with check (char_length(text) <= 2000);
create policy "anyone can read" on notes for select to anon using (true);
