-- Esquema inicial de demostración. No usar en producción sin endurecer políticas.
create extension if not exists pgcrypto;
create table if not exists public.rides (
 id uuid primary key default gen_random_uuid(),
 passenger_id uuid not null default auth.uid(),
 passenger_name text not null,
 pickup_text text not null,
 destination_text text not null,
 city text not null,
 status text not null default 'Buscando conductor',
 estimated_fare integer not null default 8000,
 created_at timestamptz not null default now()
);
create table if not exists public.driver_locations (
 user_id uuid primary key references auth.users(id) on delete cascade,
 driver_name text not null, vehicle text,
 lat double precision not null, lng double precision not null,
 online boolean not null default true, updated_at timestamptz not null default now()
);
alter table public.rides enable row level security;
alter table public.driver_locations enable row level security;
-- Estas políticas abiertas son únicamente para pruebas y deben sustituirse antes de producción.
create policy "demo read rides" on public.rides for select to authenticated using (true);
create policy "demo create rides" on public.rides for insert to authenticated with check (passenger_id=auth.uid());
create policy "demo update rides" on public.rides for update to authenticated using (true) with check (true);
create policy "demo read driver locations" on public.driver_locations for select to authenticated using (true);
create policy "demo own driver location" on public.driver_locations for all to authenticated using (user_id=auth.uid()) with check (user_id=auth.uid());
