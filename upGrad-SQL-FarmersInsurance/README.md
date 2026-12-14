# SQL Farmers Insurance Analysis (PMFBY)

upGrad PG Diploma, SQL Assignment SQL/02, MySQL. Group name: `Kalpendu_Das`.

## What is in this folder

| Path | What it is | On GitHub? |
|---|---|---|
| `SQL_Farmers_Insurance_Analysis_Kalpendu_Das.sql` | The solution file: upGrad's starter with all 29 answers filled in and tested. | Yes |
| `setup/01_create_and_load.sql` | Creates the `ndap` database and table, then loads the data. Corrected version of upGrad's `insert_data_in_table.sql`. | Yes |
| `setup/02_verify_load.sql` | Checks that the load worked (row count, years, NULLs). Changes nothing. | Yes |
| `report/` | The executive summary PDF goes here. | Yes |
| `data/` | upGrad's starter zip contents (data.csv, column_description.csv, original scripts). | No (in `.gitignore`) |

## Part A: Run it locally

### Step 1: Check MySQL is installed
Open MySQL Workbench and connect to your local server (the one you used for the Sakila exercises).

### Step 2: Allow loading a local file
The data is loaded with `LOAD DATA LOCAL INFILE`, which MySQL blocks by default. Both the server and Workbench have to allow it.

1. In Workbench: **Database → Manage Connections →** select your connection **→ Advanced** tab.
2. In the **Others** box, add a new line: `OPT_LOCAL_INFILE=1`
3. Click **Close**, then reconnect.

The script runs `SET GLOBAL local_infile = 1;` for the server side. If that line fails with an access error, connect as `root`.

### Step 3: Create the table and load the data
1. **File → Open SQL Script →** `setup/01_create_and_load.sql`
2. Check the path in the `LOAD DATA` line. It is already set to this folder:
   `C:/My Projects/Online Challenges/upGrad-SQL-FarmersInsurance/data/SQL_Assg_PMFBY_Dataset_Starter/Data_PMFBY/data.csv`
   If you move the project, change it. Use forward slashes.
3. Run the whole script (the lightning-bolt icon).
4. The last result should show `row_count = 1870`.

**If it fails:**
- `Loading local data is disabled`: repeat Step 2, then reconnect.
- `File not found`: the path in step 3.2 is wrong.
- Fallback: run only the `CREATE SCHEMA`, `USE` and `CREATE TABLE` parts, then right-click the table → **Table Data Import Wizard** → choose `data.csv`. Blank cells may then load as 0 instead of NULL, so note that as an assumption in the report.

### Step 4: Verify
Run `setup/02_verify_load.sql`. Expected results:
- 1870 rows: 2018 = 525, 2019 = 505, 2020 = 429, 2021 = 411
- 21 NULLs in each percentage column, 29 in `LandArea`, none in the amount or population columns

### Step 5: Work on the questions
Open `SQL_Farmers_Insurance_Analysis_Kalpendu_Das.sql`.
- Write each answer under `TYPE YOUR CODE BELOW >`.
- Do not edit the section headings, question text or marks lines.
- Run each query on its own (put the cursor in it and press **Ctrl+Enter**) to check the result.
- Q27 to Q29 change data (UPDATE and DELETE). Run them last. To start again from clean data, re-run `setup/01_create_and_load.sql`.

## Part B: Put it on GitHub

This folder sits inside your existing `OnlineChallenges` repo, next to `upGrad-EDA-NYCTaxi`, so there is no new repo to create.

### Step 1: Check what Git will commit
In a terminal (or Git Bash):
```
cd "C:\My Projects\Online Challenges"
git status
```
You should see `upGrad-SQL-FarmersInsurance/` as new. The `data/` folder must **not** appear; the `.gitignore` keeps it out.

### Step 2: First commit (setup only)
```
git add upGrad-SQL-FarmersInsurance
git commit -m "upGrad-SQL-FarmersInsurance: project setup"
git push
```

### Step 3: Commit as you go
After each section of answers, for example:
```
git add upGrad-SQL-FarmersInsurance
git commit -m "upGrad-SQL-FarmersInsurance: section 1-2 queries"
git push
```

## Part C: Submit

The submission page asks for two files uploaded directly (no GitHub link needed):
1. `SQL_Farmers_Insurance_Analysis_Kalpendu_Das.sql`
2. `SQL_Farmers_Insurance_Analysis_Kalpendu_Das.pdf` (from `report/`)

Both must show the group name and the assignment title. The summary must be at most 250 words and list every assumption.

## Notes for the report (assumptions)
- The table uses `DOUBLE` instead of the starter's `FLOAT` for amounts and areas, because `FLOAT` keeps only about 7 significant digits.
- Blank cells in 13 columns (the Percentage… columns and the three LandArea columns) are stored as NULL, not 0.
- "Year" in the questions is the `srcYear` column. `Year_` holds a text label such as "Calendar Year (Jan - Dec), 2020".
- All premium and SumInsured columns are in lakhs of INR (scaling factor 100000 in column_description.csv). So INR 5,00,000 = 5 (Q9), 20 crores = 2,000 (Q17), 100 crores = 10,000 (Q18).
- District-level results group by state and district together, because some district names appear in more than one state.
- Q6: the land-area filter is applied to each district record before totalling by state.
- Q12: ratio per state and year = total farmers covered / total population of the state's districts in that year.
- Q16: the INNER JOIN links each record to the (state, district, year) combinations with Insurance units > 10.
- Q17: returns the year in which each district recorded its highest premium.
- Q20: compared at aggregate level (state total SumInsured vs the total SumInsured of the district with the highest total premium); the record-level comparison returns no rows.
- Q21: state population = sum of its districts' TotalPopulation; the most populous state is Uttar Pradesh.
- Q23, Q24: ranking and running totals are per district within each state.
- Q28: only `srcYear` is changed; `YearCode` and `Year_` are left as loaded.
- Indexes on (srcStateName, srcDistrictName, srcYear) and (srcYear) are created in the setup script.
