create table if not exists public.retreat_registrations (
  id uuid primary key default gen_random_uuid(),
  submitted_at timestamptz not null default now(),
  full_name text not null,
  email text not null,
  responses jsonb not null
);

comment on table public.retreat_registrations is
  'House of Flames East Africa Retreat registrations. Responses may include passport and emergency contact information.';

alter table public.retreat_registrations enable row level security;
revoke all on table public.retreat_registrations from anon, authenticated;
grant insert (full_name, email, responses)
  on public.retreat_registrations to anon;

create policy "Public may submit a complete retreat registration"
  on public.retreat_registrations
  for insert
  to anon
  with check (true);
