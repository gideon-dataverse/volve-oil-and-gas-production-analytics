-- ============================================================
-- VOLVE OIL AND GAS PRODUCTION ANALYTICS
-- SCRIPT 05: PRODUCTION ANALYSIS
-- Database: volve_production_analytics
-- Table: public.daily_production
-- ============================================================


-- ============================================================
-- 1. OVERALL OIL, GAS AND WATER PRODUCTION TOTALS
-- ============================================================

SELECT
    SUM("BORE_OIL_VOL") AS total_oil_production,
    SUM("BORE_GAS_VOL") AS total_gas_production,
    SUM("BORE_WAT_VOL") AS total_water_production

FROM public.daily_production

WHERE "FLOW_KIND" = 'production';


-- ============================================================
-- 2. PRODUCTION BY WELLBORE
-- ============================================================

SELECT
    "WELL_BORE_CODE",

    SUM("BORE_OIL_VOL") AS total_oil_production,

    SUM("BORE_GAS_VOL") AS total_gas_production,

    SUM("BORE_WAT_VOL") AS total_water_production

FROM public.daily_production

WHERE "FLOW_KIND" = 'production'

GROUP BY "WELL_BORE_CODE"

ORDER BY total_oil_production DESC;


-- ============================================================
-- 3. ANNUAL PRODUCTION ANALYSIS
-- ============================================================

SELECT
    EXTRACT(YEAR FROM "DATEPRD") AS production_year,

    SUM("BORE_OIL_VOL") AS annual_oil_production,

    SUM("BORE_GAS_VOL") AS annual_gas_production,

    SUM("BORE_WAT_VOL") AS annual_water_production

FROM public.daily_production

WHERE "FLOW_KIND" = 'production'

GROUP BY EXTRACT(YEAR FROM "DATEPRD")

ORDER BY production_year;


-- ============================================================
-- 4. MONTHLY PRODUCTION ANALYSIS
-- ============================================================

SELECT
    DATE_TRUNC('month', "DATEPRD") AS production_month,

    SUM("BORE_OIL_VOL") AS monthly_oil_production,

    SUM("BORE_GAS_VOL") AS monthly_gas_production,

    SUM("BORE_WAT_VOL") AS monthly_water_production

FROM public.daily_production

WHERE "FLOW_KIND" = 'production'

GROUP BY DATE_TRUNC('month', "DATEPRD")

ORDER BY production_month;


-- ============================================================
-- END OF SCRIPT 05
-- ============================================================
