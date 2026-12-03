-- RealEstateWithZara property lead storage
-- This schema has already been applied to project keliqedqvptetznyamaz.
create extension if not exists pgcrypto;

create table if not exists public.property_leads (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name text not null,
  contact text not null,
  address text not null,
  city text not null,
  situation text not null,
  situations text[] not null default '{}',
  preferred_contact text not null default 'Text',
  story text,
  consent boolean not null default false,
  source text not null default 'RealEstateWithZara Property Decisions Calculator',
  calculator_inputs jsonb not null default '{}'::jsonb,
  calculator_results jsonb not null default '{}'::jsonb,
  status text not null default 'new'
    check (status in ('new','contacted','appointment_set','active','closed','not_a_fit')),
  website_page text
);

alter table public.property_leads enable row level security;
revoke all on table public.property_leads from public, anon, authenticated;
grant all on table public.property_leads to service_role;

create table if not exists public.lead_submission_limits (
  ip_hash text primary key,
  window_started_at timestamptz not null default now(),
  submission_count integer not null default 0
);
alter table public.lead_submission_limits enable row level security;
revoke all on table public.lead_submission_limits from public, anon, authenticated;
grant all on table public.lead_submission_limits to service_role;

create or replace function public.check_property_lead_rate_limit(p_ip_hash text)
returns boolean
language plpgsql
security invoker
set search_path = ''
as $$
declare
  current_count integer;
begin
  insert into public.lead_submission_limits (ip_hash, window_started_at, submission_count)
  values (p_ip_hash, now(), 1)
  on conflict (ip_hash) do update
    set submission_count = case
      when public.lead_submission_limits.window_started_at < now() - interval '1 hour' then 1
      else public.lead_submission_limits.submission_count + 1
    end,
    window_started_at = case
      when public.lead_submission_limits.window_started_at < now() - interval '1 hour' then now()
      else public.lead_submission_limits.window_started_at
    end
  returning submission_count into current_count;
  return current_count <= 5;
end;
$$;
revoke all on function public.check_property_lead_rate_limit(text) from public, anon, authenticated;
grant execute on function public.check_property_lead_rate_limit(text) to service_role;

-- The project's auto-RLS event trigger remains installed, but ordinary API roles
-- cannot call its SECURITY DEFINER function directly.
revoke all on function public.rls_auto_enable() from public, anon, authenticated;
