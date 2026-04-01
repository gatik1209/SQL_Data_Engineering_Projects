-- This script is used to build the data marts in the data warehouse.
--duckdb dw_marts.duckdb -c ".read build_marts.sql"

--STEP 1: CREATE STAR SCHEMA TABLES
.read 01_create_tables_dw.sql

--STEP 2: LOAD DATA INTO THE DATA WAREHOUSE TABLES
.read 02_load_schema_dw.sql

--STEP 3: CREATE FLAT MART
.read 03_create_flat_mart.sql

--STEP 4: CREATE SKILLS MART
.read 04_create_skills_mart.sql

--STEP 5: CREATE PRIORITY MART
.read 05_create_priority_mart.sql

--STEP 6: UPDATE PRIORITY MART (DEMO OF MERGE OPERATIONS)
.read 06_update_priority_mart.sql   