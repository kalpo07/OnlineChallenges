-- =============================================================================
-- SQL Farmers Insurance Analysis (PMFBY) - Setup: create table and load data
-- Corrected version of upGrad's insert_data_in_table.sql
--   * CREATE TABLE un-commented, stray "farmersinsurancedata" typo removed
--   * Money/area columns use DOUBLE (FLOAT keeps only ~7 significant digits)
--   * Blank cells in 13 columns are loaded as NULL (NULLIF)
--   * Windows line endings ('\r\n') in data.csv
--   * Indexes added on state, district and year for faster queries
-- Before running: replace the path in LOAD DATA with your own (forward slashes).
-- =============================================================================

SET GLOBAL local_infile = 1;

CREATE SCHEMA IF NOT EXISTS ndap;
USE ndap;

DROP TABLE IF EXISTS FarmersInsuranceData;

CREATE TABLE FarmersInsuranceData (
    rowID INT PRIMARY KEY,
    srcYear INT,
    srcStateName VARCHAR(255),
    srcDistrictName VARCHAR(255),
    InsuranceUnits INT,
    TotalFarmersCovered INT,
    ApplicationsLoaneeFarmers INT,
    ApplicationsNonLoaneeFarmers INT,
    InsuredLandArea DOUBLE,
    FarmersPremiumAmount DOUBLE,
    StatePremiumAmount DOUBLE,
    GOVPremiumAmount DOUBLE,
    GrossPremiumAmountToBePaid DOUBLE,
    SumInsured DOUBLE,
    PercentageMaleFarmersCovered DOUBLE,
    PercentageFemaleFarmersCovered DOUBLE,
    PercentageOthersCovered DOUBLE,
    PercentageSCFarmersCovered DOUBLE,
    PercentageSTFarmersCovered DOUBLE,
    PercentageOBCFarmersCovered DOUBLE,
    PercentageGeneralFarmersCovered DOUBLE,
    PercentageMarginalFarmers DOUBLE,
    PercentageSmallFarmers DOUBLE,
    PercentageOtherFarmers DOUBLE,
    YearCode INT,
    Year_ VARCHAR(255),
    Country VARCHAR(255),
    StateCode INT,
    DistrictCode INT,
    TotalPopulation INT,
    TotalPopulationUrban INT,
    TotalPopulationRural INT,
    TotalPopulationMale INT,
    TotalPopulationMaleUrban INT,
    TotalPopulationMaleRural INT,
    TotalPopulationFemale INT,
    TotalPopulationFemaleUrban INT,
    TotalPopulationFemaleRural INT,
    NumberOfHouseholds INT,
    NumberOfHouseholdsUrban INT,
    NumberOfHouseholdsRural INT,
    LandAreaUrban DOUBLE,
    LandAreaRural DOUBLE,
    LandArea DOUBLE
);

-- >>> EDIT THIS PATH <<<
LOAD DATA LOCAL INFILE 'C:/My Projects/Online Challenges/upGrad-SQL-FarmersInsurance/data/SQL_Assg_PMFBY_Dataset_Starter/Data_PMFBY/data.csv'
INTO TABLE FarmersInsuranceData
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(rowID, srcYear, srcStateName, srcDistrictName, InsuranceUnits, TotalFarmersCovered,
 ApplicationsLoaneeFarmers, ApplicationsNonLoaneeFarmers, InsuredLandArea,
 FarmersPremiumAmount, StatePremiumAmount, GOVPremiumAmount, GrossPremiumAmountToBePaid,
 SumInsured, @pMale, @pFemale, @pOthers, @pSC, @pST, @pOBC, @pGeneral,
 @pMarginal, @pSmall, @pOtherFarmers, YearCode, Year_, Country, StateCode, DistrictCode,
 TotalPopulation, TotalPopulationUrban, TotalPopulationRural, TotalPopulationMale,
 TotalPopulationMaleUrban, TotalPopulationMaleRural, TotalPopulationFemale,
 TotalPopulationFemaleUrban, TotalPopulationFemaleRural, NumberOfHouseholds,
 NumberOfHouseholdsUrban, NumberOfHouseholdsRural, @laUrban, @laRural, @la)
SET PercentageMaleFarmersCovered    = NULLIF(@pMale, ''),
    PercentageFemaleFarmersCovered  = NULLIF(@pFemale, ''),
    PercentageOthersCovered         = NULLIF(@pOthers, ''),
    PercentageSCFarmersCovered      = NULLIF(@pSC, ''),
    PercentageSTFarmersCovered      = NULLIF(@pST, ''),
    PercentageOBCFarmersCovered     = NULLIF(@pOBC, ''),
    PercentageGeneralFarmersCovered = NULLIF(@pGeneral, ''),
    PercentageMarginalFarmers       = NULLIF(@pMarginal, ''),
    PercentageSmallFarmers          = NULLIF(@pSmall, ''),
    PercentageOtherFarmers          = NULLIF(@pOtherFarmers, ''),
    LandAreaUrban                   = NULLIF(@laUrban, ''),
    LandAreaRural                   = NULLIF(@laRural, ''),
    LandArea                        = NULLIF(@la, '');

-- Indexes for the columns the analysis queries filter, group and join on
CREATE INDEX idx_state_district_year ON FarmersInsuranceData (srcStateName, srcDistrictName, srcYear);
CREATE INDEX idx_year ON FarmersInsuranceData (srcYear);

-- Quick check: expect 1870 rows
SELECT COUNT(*) AS row_count FROM FarmersInsuranceData;
