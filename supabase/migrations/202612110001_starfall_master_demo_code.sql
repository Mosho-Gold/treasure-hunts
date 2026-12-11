-- Shared QuestForge demo/master access code for STARFALL.
-- Plaintext code is intentionally not stored; only its SHA-256 hash is kept.

alter table public.starfall_access_codes
  drop constraint if exists starfall_access_codes_max_devices_check;

alter table public.starfall_access_codes
  add constraint starfall_access_codes_max_devices_check
  check (max_devices between 1 and 500);

insert into public.starfall_access_codes (
  code_hash,
  label,
  active,
  max_devices,
  expires_at
)
values (
  'e6283d427685e3528c287de6b61c1d87e620c4b80a2151dfe9fc5aa5a94f01a4',
  'QuestForge shared demo/master code',
  true,
  200,
  null
)
on conflict (code_hash) do update
set label = excluded.label,
    active = true,
    max_devices = excluded.max_devices,
    expires_at = null;
