-- Projek ujian kosong sahaja. Jalankan sekali.
begin;
create table public.rintis_laporan (
  id uuid primary key default gen_random_uuid(),
  pemilik uuid not null default auth.uid() references auth.users(id),
  masa timestamptz not null default now(),
  tiket integer not null check (tiket between 1 and 6),
  unit integer not null check (unit between tiket and least(tiket*3,6)),
  siap integer not null check (siap between 0 and unit),
  tempahan integer generated always as (unit*29) stored,
  diterima integer generated always as (siap*29) stored
);
alter table public.rintis_laporan enable row level security;
revoke all on public.rintis_laporan from anon, authenticated;
grant select, insert(tiket,unit,siap) on public.rintis_laporan to authenticated;
create policy baca_sendiri on public.rintis_laporan for select to authenticated using ((select auth.uid()) = pemilik);
create policy tambah_sendiri on public.rintis_laporan for insert to authenticated with check ((select auth.uid()) = pemilik);
commit;
