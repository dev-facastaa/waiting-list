create table public.waitlist (
  id uuid default gen_random_uuid() primary key,
  nombres text not null,
  apellidos text not null,
  correo text not null unique,
  celular text not null,
  created_at timestamptz default now()
);

alter table public.waitlist enable row level security;

create policy "allow_public_insert"
  on public.waitlist
  for insert
  to anon
  with check (true);

create policy "allow_count_read"
  on public.waitlist
  for select
  to anon
  using (true);
