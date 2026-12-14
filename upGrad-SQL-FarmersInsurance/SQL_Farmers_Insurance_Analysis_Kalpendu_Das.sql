-- SQL Farmers Insurance Analysis
-- Group: Kalpendu_Das (submitting without group due to late submission. I have discussed with the co-ordinator and they asked me to submit alone)
use ndap;


-- ----------------------------------------------------------------------------------------------
-- SECTION 1. 
-- SELECT Queries [5 Marks]

-- 	Q1.	Retrieve the names of all states (srcStateName) from the dataset.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- <write your answers in the empty spaces given, the length of solution queries (and the solution writing space) can vary>
SELECT DISTINCT srcStateName
FROM FarmersInsuranceData
ORDER BY srcStateName;


###

-- 	Q2.	Retrieve the total number of farmers covered (TotalFarmersCovered) 
-- 		and the sum insured (SumInsured) for each state (srcStateName), ordered by TotalFarmersCovered in descending order.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcStateName,
       SUM(TotalFarmersCovered) AS total_farmers_covered,
       ROUND(SUM(SumInsured), 2) AS total_sum_insured
FROM FarmersInsuranceData
GROUP BY srcStateName
ORDER BY total_farmers_covered DESC;


-- ###

-- --------------------------------------------------------------------------------------
-- SECTION 2. 
-- Filtering Data (WHERE) [15 Marks]

-- 	Q3.	Retrieve all records where Year is '2020'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT *
FROM FarmersInsuranceData
WHERE srcYear = 2020;


-- ###

-- 	Q4.	Retrieve all rows where the TotalPopulationRural is greater than 1 million and the srcStateName is 'HIMACHAL PRADESH'.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT *
FROM FarmersInsuranceData
WHERE TotalPopulationRural > 1000000
  AND srcStateName = 'HIMACHAL PRADESH';


-- ###

-- 	Q5.	Retrieve the srcStateName, srcDistrictName, and the sum of FarmersPremiumAmount for each district in the year 2018, 
-- 		and display the results ordered by FarmersPremiumAmount in ascending order.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcStateName,
       srcDistrictName,
       ROUND(SUM(FarmersPremiumAmount), 2) AS total_farmers_premium
FROM FarmersInsuranceData
WHERE srcYear = 2018
GROUP BY srcStateName, srcDistrictName
ORDER BY total_farmers_premium ASC;


-- ###

-- 	Q6.	Retrieve the total number of farmers covered (TotalFarmersCovered) and the sum of premiums (GrossPremiumAmountToBePaid) for each state (srcStateName) 
-- 		where the insured land area (InsuredLandArea) is greater than 5.0 and the Year is 2018.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Land-area filter applied to each district record before aggregating by state
SELECT srcStateName,
       SUM(TotalFarmersCovered) AS total_farmers_covered,
       ROUND(SUM(GrossPremiumAmountToBePaid), 2) AS total_gross_premium
FROM FarmersInsuranceData
WHERE InsuredLandArea > 5.0
  AND srcYear = 2018
GROUP BY srcStateName
ORDER BY total_farmers_covered DESC;


	  
-- ###
-- ------------------------------------------------------------------------------------------------

-- SECTION 3.
-- Aggregation (GROUP BY) [10 marks]

-- 	Q7. 	Calculate the average insured land area (InsuredLandArea) for each year (srcYear).
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcYear,
       ROUND(AVG(InsuredLandArea), 2) AS avg_insured_land_area
FROM FarmersInsuranceData
GROUP BY srcYear
ORDER BY srcYear;



-- ###

-- 	Q8. 	Calculate the total number of farmers covered (TotalFarmersCovered) for each district (srcDistrictName) where Insurance units is greater than 0.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Grouped by state as well, so districts with the same name in different states stay separate
SELECT srcStateName,
       srcDistrictName,
       SUM(TotalFarmersCovered) AS total_farmers_covered
FROM FarmersInsuranceData
WHERE InsuranceUnits > 0
GROUP BY srcStateName, srcDistrictName
ORDER BY total_farmers_covered DESC;



-- ###

-- 	Q9.	For each state (srcStateName), calculate the total premium amounts (FarmersPremiumAmount, StatePremiumAmount, GOVPremiumAmount) 
-- 		and the total number of farmers covered (TotalFarmersCovered). Only include records where the sum insured (SumInsured) is greater than 500,000 (remember to check for scaling).
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Amounts are stored in lakhs (scaling factor 100000), so INR 5,00,000 = 5
SELECT srcStateName,
       ROUND(SUM(FarmersPremiumAmount), 2) AS total_farmers_premium,
       ROUND(SUM(StatePremiumAmount), 2)   AS total_state_premium,
       ROUND(SUM(GOVPremiumAmount), 2)     AS total_gov_premium,
       SUM(TotalFarmersCovered)            AS total_farmers_covered
FROM FarmersInsuranceData
WHERE SumInsured > 5
GROUP BY srcStateName
ORDER BY total_farmers_covered DESC;




-- ###

-- -------------------------------------------------------------------------------------------------
-- SECTION 4.
-- Sorting Data (ORDER BY) [10 Marks]

-- 	Q10.	Retrieve the top 5 districts (srcDistrictName) with the highest TotalPopulation in the year 2020.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT srcStateName,
       srcDistrictName,
       TotalPopulation
FROM FarmersInsuranceData
WHERE srcYear = 2020
ORDER BY TotalPopulation DESC
LIMIT 5;




-- ###

-- 	Q11.	Retrieve the srcStateName, srcDistrictName, and SumInsured for the 10 districts with the lowest non-zero FarmersPremiumAmount, 
-- 		ordered by insured sum and then the FarmersPremiumAmount.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Pick the 10 records with the lowest non-zero premium, then order them as asked
SELECT srcStateName,
       srcDistrictName,
       SumInsured,
       FarmersPremiumAmount
FROM (
    SELECT srcStateName, srcDistrictName, SumInsured, FarmersPremiumAmount
    FROM FarmersInsuranceData
    WHERE FarmersPremiumAmount > 0
    ORDER BY FarmersPremiumAmount ASC
    LIMIT 10
) AS lowest_premium
ORDER BY SumInsured ASC, FarmersPremiumAmount ASC;



###

-- 	Q12. 	Retrieve the top 3 states (srcStateName) along with the year (srcYear) where the ratio of insured farmers (TotalFarmersCovered) to the total population (TotalPopulation) is highest. 
-- 		Sort the results by the ratio in descending order.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Ratio per state and year = total farmers covered / total population of its districts
SELECT srcStateName,
       srcYear,
       ROUND(SUM(TotalFarmersCovered) / NULLIF(SUM(TotalPopulation), 0), 4) AS farmers_to_population_ratio
FROM FarmersInsuranceData
GROUP BY srcStateName, srcYear
ORDER BY farmers_to_population_ratio DESC
LIMIT 3;



-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 5.
-- String Functions [6 Marks]

-- 	Q13. 	Create StateShortName by retrieving the first 3 characters of the srcStateName for each unique state.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT DISTINCT srcStateName,
       LEFT(srcStateName, 3) AS StateShortName
FROM FarmersInsuranceData
ORDER BY srcStateName;



-- ###

-- 	Q14. 	Retrieve the srcDistrictName where the district name starts with 'B'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT DISTINCT srcDistrictName
FROM FarmersInsuranceData
WHERE srcDistrictName LIKE 'B%'
ORDER BY srcDistrictName;



-- ###

-- 	Q15. 	Retrieve the srcStateName and srcDistrictName where the district name contains the word 'pur' at the end.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT DISTINCT srcStateName,
       srcDistrictName
FROM FarmersInsuranceData
WHERE srcDistrictName LIKE '%pur'
ORDER BY srcStateName, srcDistrictName;


-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 6.
-- Joins [14 Marks]

-- 	Q16. 	Perform an INNER JOIN between the srcStateName and srcDistrictName columns to retrieve the aggregated FarmersPremiumAmount for districts where the district’s Insurance units for an individual year are greater than 10.
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Join each record to the list of (state, district, year) where Insurance units > 10,
-- then aggregate the farmers' premium for those district-years
SELECT f.srcStateName,
       f.srcDistrictName,
       ROUND(SUM(f.FarmersPremiumAmount), 2) AS total_farmers_premium
FROM FarmersInsuranceData AS f
INNER JOIN (
    SELECT DISTINCT srcStateName, srcDistrictName, srcYear
    FROM FarmersInsuranceData
    WHERE InsuranceUnits > 10
) AS d
    ON  f.srcStateName    = d.srcStateName
    AND f.srcDistrictName = d.srcDistrictName
    AND f.srcYear         = d.srcYear
GROUP BY f.srcStateName, f.srcDistrictName
ORDER BY total_farmers_premium DESC;



-- ###

-- 	Q17.	Write a query that retrieves srcStateName, srcDistrictName, Year, TotalPopulation for each district and the the highest recorded FarmersPremiumAmount for that district over all available years
-- 		Return only those districts where the highest FarmersPremiumAmount exceeds 20 crores.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- 20 crores = 2,000 lakhs (amounts are stored in lakhs)
-- Returns the year in which each district recorded its highest premium
SELECT f.srcStateName,
       f.srcDistrictName,
       f.srcYear,
       f.TotalPopulation,
       m.max_farmers_premium
FROM FarmersInsuranceData AS f
INNER JOIN (
    SELECT srcStateName, srcDistrictName,
           MAX(FarmersPremiumAmount) AS max_farmers_premium
    FROM FarmersInsuranceData
    GROUP BY srcStateName, srcDistrictName
    HAVING MAX(FarmersPremiumAmount) > 2000
) AS m
    ON  f.srcStateName         = m.srcStateName
    AND f.srcDistrictName      = m.srcDistrictName
    AND f.FarmersPremiumAmount = m.max_farmers_premium
ORDER BY m.max_farmers_premium DESC;



-- ###

-- 	Q18.	Perform a LEFT JOIN to combine the total population statistics with the farmers’ data (TotalFarmersCovered, SumInsured) for each district and state. 
-- 		Return the total premium amount (FarmersPremiumAmount) and the average population count for each district aggregated over the years, where the total FarmersPremiumAmount is greater than 100 crores.
-- 		Sort the results by total farmers' premium amount, highest first.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- 100 crores = 10,000 lakhs (amounts are stored in lakhs)
SELECT p.srcStateName,
       p.srcDistrictName,
       ROUND(p.avg_total_population, 0)      AS avg_total_population,
       fd.total_farmers_covered,
       ROUND(fd.total_sum_insured, 2)        AS total_sum_insured,
       ROUND(fd.total_farmers_premium, 2)    AS total_farmers_premium
FROM (
    SELECT srcStateName, srcDistrictName,
           AVG(TotalPopulation) AS avg_total_population
    FROM FarmersInsuranceData
    GROUP BY srcStateName, srcDistrictName
) AS p
LEFT JOIN (
    SELECT srcStateName, srcDistrictName,
           SUM(TotalFarmersCovered)  AS total_farmers_covered,
           SUM(SumInsured)           AS total_sum_insured,
           SUM(FarmersPremiumAmount) AS total_farmers_premium
    FROM FarmersInsuranceData
    GROUP BY srcStateName, srcDistrictName
) AS fd
    ON  p.srcStateName    = fd.srcStateName
    AND p.srcDistrictName = fd.srcDistrictName
WHERE fd.total_farmers_premium > 10000
ORDER BY fd.total_farmers_premium DESC;




-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 7.
-- Subqueries [10 Marks]

-- 	Q19.	Write a query to find the districts (srcDistrictName) where the TotalFarmersCovered is greater than the average TotalFarmersCovered across all records.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT DISTINCT srcStateName,
       srcDistrictName
FROM FarmersInsuranceData
WHERE TotalFarmersCovered > (
    SELECT AVG(TotalFarmersCovered)
    FROM FarmersInsuranceData
)
ORDER BY srcStateName, srcDistrictName;




-- ###

-- 	Q20.	Write a query to find the srcStateName where the SumInsured is higher than the SumInsured of the district with the highest FarmersPremiumAmount.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Compared at aggregate level: each state's total SumInsured vs the total SumInsured
-- of the district with the highest total FarmersPremiumAmount (a record-level comparison returns no rows)
SELECT srcStateName,
       ROUND(SUM(SumInsured), 2) AS total_sum_insured
FROM FarmersInsuranceData
GROUP BY srcStateName
HAVING SUM(SumInsured) > (
    SELECT SUM(SumInsured)
    FROM FarmersInsuranceData
    GROUP BY srcStateName, srcDistrictName
    ORDER BY SUM(FarmersPremiumAmount) DESC
    LIMIT 1
)
ORDER BY total_sum_insured DESC;




-- ###

-- 	Q21.	Write a query to find the srcDistrictName where the FarmersPremiumAmount is higher than the average FarmersPremiumAmount of the state that has the highest TotalPopulation.
-- ###
-- 	[5 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- State population = sum of its districts' TotalPopulation (census figure, same in every year)
SELECT DISTINCT srcStateName,
       srcDistrictName
FROM FarmersInsuranceData
WHERE FarmersPremiumAmount > (
    SELECT AVG(FarmersPremiumAmount)
    FROM FarmersInsuranceData
    WHERE srcStateName = (
        SELECT srcStateName
        FROM FarmersInsuranceData
        GROUP BY srcStateName
        ORDER BY SUM(TotalPopulation) DESC
        LIMIT 1
    )
)
ORDER BY srcStateName, srcDistrictName;




-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 8.
-- Advanced SQL Functions (Window Functions) [10 Marks]

-- 	Q22.	Use the ROW_NUMBER() function to assign a row number to each record in the dataset ordered by total farmers covered in descending order.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
SELECT ROW_NUMBER() OVER (ORDER BY TotalFarmersCovered DESC) AS row_num,
       rowID,
       srcYear,
       srcStateName,
       srcDistrictName,
       TotalFarmersCovered
FROM FarmersInsuranceData
ORDER BY row_num;




-- ###

-- 	Q23.	Use the RANK() function to rank the districts (srcDistrictName) based on the SumInsured (descending) and partition by alphabetical srcStateName.
-- ###
-- 	[3 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Districts ranked within each state by their total SumInsured across all years
SELECT srcStateName,
       srcDistrictName,
       ROUND(SUM(SumInsured), 2) AS total_sum_insured,
       RANK() OVER (PARTITION BY srcStateName
                    ORDER BY SUM(SumInsured) DESC) AS sum_insured_rank
FROM FarmersInsuranceData
GROUP BY srcStateName, srcDistrictName
ORDER BY srcStateName ASC, sum_insured_rank ASC;



-- ###

-- 	Q24.	Use the SUM() window function to calculate a cumulative sum of FarmersPremiumAmount for each district (srcDistrictName), ordered ascending by the srcYear, partitioned by srcStateName.
-- ###
-- 	[4 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Partitioned by state and district so the running total restarts for each district
SELECT srcStateName,
       srcDistrictName,
       srcYear,
       FarmersPremiumAmount,
       ROUND(SUM(FarmersPremiumAmount) OVER (PARTITION BY srcStateName, srcDistrictName
                                             ORDER BY srcYear ASC), 2) AS cumulative_farmers_premium
FROM FarmersInsuranceData
ORDER BY srcStateName, srcDistrictName, srcYear;




-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 9.
-- Data Integrity (Constraints, Foreign Keys) [4 Marks]

-- 	Q25.	Create a table 'districts' with DistrictCode as the primary key and columns for DistrictName and StateCode. 
-- 		Create another table 'states' with StateCode as primary key and column for StateName.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- states is created first because districts will reference it (Q26)
DROP TABLE IF EXISTS districts;
DROP TABLE IF EXISTS states;

CREATE TABLE states (
    StateCode INT PRIMARY KEY,
    StateName VARCHAR(255) NOT NULL
);

CREATE TABLE districts (
    DistrictCode INT PRIMARY KEY,
    DistrictName VARCHAR(255) NOT NULL,
    StateCode    INT NOT NULL
);




-- ###

-- 	Q26.	Add a foreign key constraint to the districts table that references the StateCode column from a states table.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
ALTER TABLE districts
    ADD CONSTRAINT fk_districts_state
    FOREIGN KEY (StateCode) REFERENCES states (StateCode)
    ON UPDATE CASCADE
    ON DELETE RESTRICT;




-- ###

-- -------------------------------------------------------------------------------------------------

-- SECTION 10.
-- UPDATE and DELETE [6 Marks]

-- 	Q27.	Update the FarmersPremiumAmount to 500.0 for the record where rowID is 1.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
-- Value is set in the table's own unit (lakhs), as given in the question
SET SQL_SAFE_UPDATES = 0;

UPDATE FarmersInsuranceData
SET FarmersPremiumAmount = 500.0
WHERE rowID = 1;




-- ###

-- 	Q28.	Update the Year to '2021' for all records where srcStateName is 'HIMACHAL PRADESH'.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
UPDATE FarmersInsuranceData
SET srcYear = 2021
WHERE srcStateName = 'HIMACHAL PRADESH';



-- ###

-- 	Q29.	Delete all records where the TotalFarmersCovered is less than 10000 and Year is 2020.
-- ###
-- 	[2 Marks]
-- ###
-- TYPE YOUR CODE BELOW >
DELETE FROM FarmersInsuranceData
WHERE TotalFarmersCovered < 10000
  AND srcYear = 2020;

SET SQL_SAFE_UPDATES = 1;



-- ###