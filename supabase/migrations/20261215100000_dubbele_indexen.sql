-- Dubbele indexen opruimen (Supabase-advisor "duplicate_index", 15-12-2026).
-- Beide stonden alleen in de live database, in geen enkele migratie:
--   idx_shifts_day   = shifts_day_idx (day_id), die blijft staan;
--   idx_days_edition = de unieke sleutel days_edition_id_datum_key (edition_id, datum).
-- Weghalen kost niets aan snelheid: de overgebleven index dekt precies dezelfde kolommen.
drop index if exists public.idx_shifts_day;
drop index if exists public.idx_days_edition;
