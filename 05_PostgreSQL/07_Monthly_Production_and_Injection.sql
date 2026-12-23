-- =========================================================
-- VOLVE OIL AND GAS PRODUCTION ANALYTICS
-- SCRIPT 07: MONTHLY PRODUCTION AND INJECTION
-- =========================================================


-- 1. MONTHLY WATER INJECTION

SELECT
    DATE_TRUNC('month', "DATEPRD") AS injection_month,
    SUM("BORE_WI_VOL") AS monthly_water_injection
FROM public.daily_production
WHERE
    "FLOW_KIND" = 'injection'
    AND "BORE_WI_VOL" IS NOT NULL
GROUP BY DATE_TRUNC('month', "DATEPRD")
ORDER BY injection_month;


-- 2. MONTHLY WATER PRODUCTION

SELECT
    DATE_TRUNC('month', "DATEPRD") AS production_month,
    SUM("BORE_WAT_VOL") AS monthly_water_production
FROM public.daily_production
WHERE
    "FLOW_KIND" = 'production'
    AND "BORE_WAT_VOL" IS NOT NULL
GROUP BY DATE_TRUNC('month', "DATEPRD")
ORDER BY production_month;


-- 3. MONTHLY WATER INJECTION VS WATER PRODUCTION

SELECT
    DATE_TRUNC('month', "DATEPRD") AS production_month,

    SUM("BORE_WI_VOL") FILTER (
        WHERE "FLOW_KIND" = 'injection'
    ) AS monthly_water_injection,

    SUM("BORE_WAT_VOL") FILTER (
        WHERE "FLOW_KIND" = 'production'
    ) AS monthly_water_production

FROM public.daily_production
GROUP BY DATE_TRUNC('month', "DATEPRD")
ORDER BY production_month;


-- 4. VALIDATE MONTHLY NULL VALUES

SELECT
    COUNT(*) AS total_months,

    COUNT(*) FILTER (
        WHERE monthly_water_injection IS NULL
    ) AS months_without_injection_volume,

    COUNT(*) FILTER (
        WHERE monthly_water_production IS NULL
    ) AS months_without_production_volume

FROM (
    SELECT
        DATE_TRUNC('month', "DATEPRD") AS production_month,

        SUM("BORE_WI_VOL") FILTER (
            WHERE "FLOW_KIND" = 'injection'
        ) AS monthly_water_injection,

        SUM("BORE_WAT_VOL") FILTER (
            WHERE "FLOW_KIND" = 'production'
        ) AS monthly_water_production

    FROM public.daily_production
    GROUP BY DATE_TRUNC('month', "DATEPRD")
) AS monthly_comparison;


-- =========================================================
-- END OF SCRIPT 07
-- =========================================================
