-- ============================================================
-- VOLVE OIL AND GAS PRODUCTION ANALYTICS
-- SCRIPT 06: INJECTION ANALYSIS
-- Database: volve_production_analytics
-- Table: public.daily_production
-- ============================================================


-- ============================================================
-- 1. TOTAL WATER INJECTION
-- ============================================================

SELECT
    SUM("BORE_WI_VOL") AS total_water_injection

FROM public.daily_production

WHERE "FLOW_KIND" = 'injection';


-- ============================================================
-- 2. WATER INJECTION BY WELLBORE
-- ============================================================

SELECT
    "WELL_BORE_CODE",

    SUM("BORE_WI_VOL") AS total_water_injection,

    COUNT("BORE_WI_VOL") AS records_with_injection_volume

FROM public.daily_production

WHERE "FLOW_KIND" = 'injection'

GROUP BY "WELL_BORE_CODE"

ORDER BY total_water_injection DESC;


-- ============================================================
-- 3. AVERAGE DAILY INJECTION RATE
-- ============================================================

SELECT
    SUM("BORE_WI_VOL") AS total_valid_injection_volume,

    SUM("ON_STREAM_HRS") AS total_valid_operating_hours,

    (
        SUM("BORE_WI_VOL")
        / NULLIF(SUM("ON_STREAM_HRS"), 0)
    ) * 24 AS average_daily_injection_rate

FROM public.daily_production

WHERE
    "FLOW_KIND" = 'injection'
    AND "BORE_WI_VOL" IS NOT NULL
    AND "ON_STREAM_HRS" > 0;


-- ============================================================
-- 4. INJECTION-TO-PRODUCTION WATER RATIO
-- ============================================================

SELECT
    SUM(
        CASE
            WHEN "FLOW_KIND" = 'injection'
            THEN "BORE_WI_VOL"
            ELSE 0
        END
    ) AS total_water_injection,

    SUM(
        CASE
            WHEN "FLOW_KIND" = 'production'
            THEN "BORE_WAT_VOL"
            ELSE 0
        END
    ) AS total_water_production,

    SUM(
        CASE
            WHEN "FLOW_KIND" = 'injection'
            THEN "BORE_WI_VOL"
            ELSE 0
        END
    )
    /
    NULLIF(
        SUM(
            CASE
                WHEN "FLOW_KIND" = 'production'
                THEN "BORE_WAT_VOL"
                ELSE 0
            END
        ), 0
    ) AS injection_to_production_ratio

FROM public.daily_production;


-- ============================================================
-- 5. ACTIVE INJECTION WELLS
-- ============================================================

SELECT
    COUNT(DISTINCT "WELL_BORE_CODE") AS active_injection_wells

FROM public.daily_production

WHERE
    "FLOW_KIND" = 'injection'
    AND "BORE_WI_VOL" > 0;


-- ============================================================
-- 6. INJECTION VOLUME DATA QUALITY
-- ============================================================

SELECT
    COUNT(*) FILTER (
        WHERE "BORE_WI_VOL" = 0
    ) AS zero_injection_records,

    COUNT(*) FILTER (
        WHERE "BORE_WI_VOL" < 0
    ) AS negative_injection_records,

    COUNT(*) FILTER (
        WHERE "BORE_WI_VOL" IS NULL
    ) AS null_injection_records

FROM public.daily_production

WHERE "FLOW_KIND" = 'injection';


-- ============================================================
-- END OF SCRIPT 06
-- ============================================================
