-- ============================================================
-- VOLVE OIL AND GAS PRODUCTION ANALYTICS
-- SCRIPT 01: DATABASE AND TABLE CREATION
-- ============================================================

-- PURPOSE:
-- Create the PostgreSQL database and the table
-- used for the Volve production analytics project.

-- STEP 1: CREATE DATABASE
-- Execute this statement while connected to another database,
-- such as the default postgres database.

CREATE DATABASE volve_production_analytics;


-- STEP 2: CONNECT TO THE NEW DATABASE
-- In pgAdmin, connect to volve_production_analytics
-- before executing the CREATE TABLE statement.


-- STEP 3: CREATE PRODUCTION TABLE

CREATE TABLE public.daily_production (
    "DATEPRD" TIMESTAMP,
    "WELL_BORE_CODE" TEXT,
    "NPD_WELL_BORE_CODE" TEXT,
    "NPD_WELL_BORE_NAME" TEXT,
    "NPD_FIELD_CODE" TEXT,
    "NPD_FIELD_NAME" TEXT,
    "NPD_FACILITY_CODE" TEXT,
    "NPD_FACILITY_NAME" TEXT,
    "ON_STREAM_HRS" NUMERIC,
    "AVG_DOWNHOLE_PRESSURE" NUMERIC,
    "AVG_DP_TUBING" NUMERIC,
    "AVG_ANNULUS_PRESS" NUMERIC,
    "AVG_CHOKE_SIZE_P" NUMERIC,
    "AVG_CHOKE_UOM" TEXT,
    "AVG_WHP_P" NUMERIC,
    "AVG_WHT_P" NUMERIC,
    "AVG_DOWNHOLE_TEMPERATURE" NUMERIC,
    "DP_CHOKE_SIZE" NUMERIC,
    "BORE_OIL_VOL" NUMERIC,
    "BORE_GAS_VOL" NUMERIC,
    "BORE_WAT_VOL" NUMERIC,
    "BORE_WI_VOL" NUMERIC,
    "FLOW_KIND" TEXT,
    "WELL_TYPE" TEXT
);

-- END OF SCRIPT

