-- ============================================================
-- VOLVE OIL AND GAS PRODUCTION ANALYTICS
-- SCRIPT 02: IMPORT VALIDATION
-- ============================================================

-- 1. Verify total number of imported records

SELECT COUNT(*) AS total_records
FROM public.daily_production;


-- 2. Verify total number of columns

SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name = 'daily_production';


-- 3. Verify earliest and latest production dates

SELECT
    MIN("DATEPRD") AS earliest_production_date,
    MAX("DATEPRD") AS latest_production_date
FROM public.daily_production;


-- 4. Verify number of distinct wellbores

SELECT
    COUNT(DISTINCT "WELL_BORE_CODE") AS distinct_wellbores
FROM public.daily_production;

-- END OF SCRIPT
