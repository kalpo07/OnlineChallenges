-- =============================================================================
-- SQL Farmers Insurance Analysis (PMFBY) - Setup: verify the load
-- Run after 01_create_and_load.sql. Nothing here changes data.
-- =============================================================================
USE ndap;

-- 1. Row count (expect 1870) and years covered (expect 2018-2021)
SELECT COUNT(*) AS row_count FROM FarmersInsuranceData;
SELECT srcYear, COUNT(*) AS rows_per_year FROM FarmersInsuranceData GROUP BY srcYear ORDER BY srcYear;

-- 2. NULL count per column that can be blank in the source CSV
SELECT
  SUM(PercentageMaleFarmersCovered IS NULL)    AS null_pct_male,
  SUM(PercentageFemaleFarmersCovered IS NULL)  AS null_pct_female,
  SUM(PercentageSCFarmersCovered IS NULL)      AS null_pct_sc,
  SUM(PercentageMarginalFarmers IS NULL)       AS null_pct_marginal,
  SUM(LandArea IS NULL)                        AS null_land_area,
  SUM(FarmersPremiumAmount IS NULL)            AS null_farmers_premium,
  SUM(SumInsured IS NULL)                      AS null_sum_insured,
  SUM(TotalPopulation IS NULL)                 AS null_total_population
FROM FarmersInsuranceData;

-- 3. Spot check
SELECT rowID, srcYear, srcStateName, srcDistrictName, TotalFarmersCovered, FarmersPremiumAmount, SumInsured
FROM FarmersInsuranceData ORDER BY rowID LIMIT 5;
