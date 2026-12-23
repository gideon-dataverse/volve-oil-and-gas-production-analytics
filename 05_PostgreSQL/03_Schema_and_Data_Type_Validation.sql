-- ============================================================
-- VOLVE OIL AND GAS PRODUCTION ANALYTICS
-- SCRIPT 03: SCHEMA AND DATA TYPE VALIDATION
-- ============================================================

-- PURPOSE:
-- Inspect the structure of the daily_production table.
-- Validate column names, ordinal positions, data types
-- and NULL allowance.

SELECT
    ordinal_position,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'daily_production'
ORDER BY ordinal_position;

-- END OF SCRIPT
