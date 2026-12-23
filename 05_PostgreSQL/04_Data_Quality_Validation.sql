-- ============================================================
-- VOLVE OIL AND GAS PRODUCTION ANALYTICS
-- SCRIPT 04: DATA QUALITY VALIDATION
-- ============================================================

-- DATABASE: volve_production_analytics
-- TABLE: public.daily_production
--
-- PURPOSE:
-- To assess the quality and reliability of the cleaned
-- production dataset through PostgreSQL validation.
--
-- VALIDATION AREAS:
-- 1. Missing values
-- 2. Duplicate date-wellbore combinations
-- 3. Duplicate complete records
-- 4. Negative water production volumes
-- 5. Operating hours exceeding 24
-- 6. Zero downhole pressure records
-- 7. FLOW_KIND distribution
-- 8. WELL_TYPE distribution
-- 9. FLOW_KIND and WELL_TYPE consistency
--
-- ============================================================


-- ============================================================
-- 1. MISSING VALUES VALIDATION
-- ============================================================

-- Check missing values across the first seven numerical
-- measurement columns.

SELECT
    COUNT(*) FILTER (WHERE "AVG_DOWNHOLE_TEMPERATURE" IS NULL)
        AS missing_downhole_temperature,

    COUNT(*) FILTER (WHERE "AVG_CHOKE_UOM" IS NULL)
        AS missing_choke_uom,

    COUNT(*) FILTER (WHERE "BORE_WAT_VOL" IS NULL)
        AS missing_water_volume,

    COUNT(*) FILTER (WHERE "BORE_OIL_VOL" IS NULL)
        AS missing_oil_volume,

    COUNT(*) FILTER (WHERE "BORE_GAS_VOL" IS NULL)
        AS missing_gas_volume,

    COUNT(*) FILTER (WHERE "BORE_WI_VOL" IS NULL)
        AS missing_injection_volume,

    COUNT(*) FILTER (WHERE "ON_STREAM_HRS" IS NULL)
        AS missing_operating_hours

FROM public.daily_production;


-- Check missing values across the remaining numerical
-- measurement columns.

SELECT
    COUNT(*) FILTER (WHERE "AVG_DOWNHOLE_PRESSURE" IS NULL)
        AS missing_downhole_pressure,

    COUNT(*) FILTER (WHERE "AVG_DP_TUBING" IS NULL)
        AS missing_dp_tubing,

    COUNT(*) FILTER (WHERE "AVG_ANNULUS_PRESS" IS NULL)
        AS missing_annulus_pressure,

    COUNT(*) FILTER (WHERE "AVG_CHOKE_SIZE_P" IS NULL)
        AS missing_choke_size,

    COUNT(*) FILTER (WHERE "AVG_WHP_P" IS NULL)
        AS missing_whp,

    COUNT(*) FILTER (WHERE "AVG_WHT_P" IS NULL)
        AS missing_wht,

    COUNT(*) FILTER (WHERE "DP_CHOKE_SIZE" IS NULL)
        AS missing_dp_choke

FROM public.daily_production;


-- ============================================================
-- 2. DUPLICATE DATE-WELLBORE VALIDATION
-- ============================================================

-- Identify duplicate combinations of production date
-- and wellbore code.

SELECT
    COUNT(*) AS duplicate_date_wellbore_groups
FROM (
    SELECT
        "DATEPRD",
        "WELL_BORE_CODE"
    FROM public.daily_production
    GROUP BY
        "DATEPRD",
        "WELL_BORE_CODE"
    HAVING COUNT(*) > 1
) AS duplicates;


-- ============================================================
-- 3. DUPLICATE COMPLETE RECORD VALIDATION
-- ============================================================

-- Identify identical complete records across all 24 columns.

SELECT
    COUNT(*) AS duplicate_complete_row_groups
FROM (
    SELECT *
    FROM public.daily_production
    GROUP BY
        "DATEPRD",
        "WELL_BORE_CODE",
        "NPD_WELL_BORE_CODE",
        "NPD_WELL_BORE_NAME",
        "NPD_FIELD_CODE",
        "NPD_FIELD_NAME",
        "NPD_FACILITY_CODE",
        "NPD_FACILITY_NAME",
        "ON_STREAM_HRS",
        "AVG_DOWNHOLE_PRESSURE",
        "AVG_DP_TUBING",
        "AVG_ANNULUS_PRESS",
        "AVG_CHOKE_SIZE_P",
        "AVG_CHOKE_UOM",
        "AVG_WHP_P",
        "AVG_WHT_P",
        "AVG_DOWNHOLE_TEMPERATURE",
        "DP_CHOKE_SIZE",
        "BORE_OIL_VOL",
        "BORE_GAS_VOL",
        "BORE_WAT_VOL",
        "BORE_WI_VOL",
        "FLOW_KIND",
        "WELL_TYPE"
    HAVING COUNT(*) > 1
) AS duplicates;


-- ============================================================
-- 4. NEGATIVE WATER VOLUME VALIDATION
-- ============================================================

-- Identify records containing negative water production
-- volumes.

SELECT
    COUNT(*) AS negative_water_volume_records
FROM public.daily_production
WHERE "BORE_WAT_VOL" < 0;


-- ============================================================
-- 5. OPERATING HOURS VALIDATION
-- ============================================================

-- Identify records where daily operating hours exceed 24.

SELECT
    COUNT(*) AS records_above_24_operating_hours
FROM public.daily_production
WHERE "ON_STREAM_HRS" > 24;


-- ============================================================
-- 6. ZERO DOWNHOLE PRESSURE VALIDATION
-- ============================================================

-- Identify records with zero average downhole pressure.

SELECT
    COUNT(*) AS zero_downhole_pressure_records
FROM public.daily_production
WHERE "AVG_DOWNHOLE_PRESSURE" = 0;


-- ============================================================
-- 7. FLOW KIND DISTRIBUTION
-- ============================================================

-- Examine the distribution of production and injection
-- records.

SELECT
    "FLOW_KIND",
    COUNT(*) AS total_records
FROM public.daily_production
GROUP BY "FLOW_KIND"
ORDER BY "FLOW_KIND";


-- ============================================================
-- 8. WELL TYPE DISTRIBUTION
-- ============================================================

-- Examine the distribution of well classifications.

SELECT
    "WELL_TYPE",
    COUNT(*) AS total_records
FROM public.daily_production
GROUP BY "WELL_TYPE"
ORDER BY "WELL_TYPE";


-- ============================================================
-- 9. FLOW KIND AND WELL TYPE CONSISTENCY
-- ============================================================

-- Cross-check flow classifications against well types
-- to identify potentially inconsistent combinations.

SELECT
    "FLOW_KIND",
    "WELL_TYPE",
    COUNT(*) AS total_records
FROM public.daily_production
GROUP BY
    "FLOW_KIND",
    "WELL_TYPE"
ORDER BY
    "FLOW_KIND",
    "WELL_TYPE";


-- ============================================================
-- END OF SCRIPT 04
-- ============================================================
