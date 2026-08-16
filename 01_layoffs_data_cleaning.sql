-- ==============================================================================
-- PROJECT: Data Cleaning in MySQL (2026-8) 
-- DATASET: Layoffs (Source: Kaggle) (Updated 2024 Version)
-- OBJECTIVE: Clean, standardize, and prepare raw data for exploratory analysis
-- ==============================================================================
-- @block
-- ------------------------------------------------------------------------------
-- STEP 1: CREATE A STAGING TABLE
-- Purpose: Create a backup of the raw data (layoffs) to ensure the original 
-- dataset remains untouched during the cleaning process.
-- ------------------------------------------------------------------------------
DROP TABLE IF EXISTS layoffs_staging;

CREATE TABLE layoffs_staging LIKE layoffs;

INSERT INTO
    layoffs_staging
SELECT
    *
FROM
    layoffs;

-- @block
-- ------------------------------------------------------------------------------
-- STEP 2: REMOVE DUPLICATES
-- Purpose: Identify and remove duplicate rows using Window Functions (ROW_NUMBER).
-- A new staging table (layoffs_staging_2) is created to hold the deduplicated data.
-- ------------------------------------------------------------------------------
DROP TABLE IF EXISTS layoffs_staging_2;

-- Create a new table with a 'row_num' column to flag duplicates
CREATE TABLE layoffs_staging_2 (
    `company` TEXT,
    `location` TEXT,
    `total_laid_off` TEXT,
    `date` TEXT,
    `percentage_laid_off` TEXT,
    `industry` TEXT,
    `source` TEXT,
    `stage` TEXT,
    `funds_raised` TEXT,
    `country` TEXT,
    `date_added` TEXT,
    `row_num` INT
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

-- Insert data and assign row numbers based on unique combinations
INSERT INTO
    layoffs_staging_2
SELECT
    *,
    ROW_NUMBER() OVER(
        PARTITION BY company,
        location,
        total_laid_off,
        `date`,
        percentage_laid_off,
        industry,
        source,
        stage,
        funds_raised,
        country,
        date_added
    ) AS row_num
FROM
    layoffs_staging;

-- Delete the identified duplicates
DELETE FROM
    layoffs_staging_2
WHERE
    row_num > 1;

-- @block
-- ------------------------------------------------------------------------------
-- STEP 3: STANDARDIZE DATA & CLEAN TEXT STRINGS
-- Purpose: Fix formatting issues, typos, and prep strings for type conversion.
-- ------------------------------------------------------------------------------
-- Trim extra whitespaces
UPDATE
    layoffs_staging_2
SET
    company = TRIM(company);

-- Unify Industry names
UPDATE
    layoffs_staging_2
SET
    industry = 'Crypto'
WHERE
    industry LIKE 'Crypto%';

-- Fix typos and special characters in Location names
UPDATE
    layoffs_staging_2
SET
    location = 'Dusseldorf'
WHERE
    location LIKE 'DÃ¼sseldorf%';

UPDATE
    layoffs_staging_2
SET
    location = 'Malmo'
WHERE
    location LIKE 'MalmÃ%';

UPDATE
    layoffs_staging_2
SET
    location = 'Florianopolis'
WHERE
    location LIKE 'FlorianÃ³polis%';

-- Standardize Country names
UPDATE
    layoffs_staging_2
SET
    country = 'United States'
WHERE
    country LIKE 'United States.%';

-- Convert CSV Blank Strings '' and text 'NULL' to actual Database NULLs
UPDATE
    layoffs_staging_2
SET
    industry = NULL
WHERE
    industry = ''
    OR industry = 'NULL';

UPDATE
    layoffs_staging_2
SET
    total_laid_off = NULL
WHERE
    total_laid_off = ''
    OR total_laid_off = 'NULL';

UPDATE
    layoffs_staging_2
SET
    percentage_laid_off = NULL
WHERE
    percentage_laid_off = ''
    OR percentage_laid_off = 'NULL';

UPDATE
    layoffs_staging_2
SET
    funds_raised = NULL
WHERE
    funds_raised = ''
    OR funds_raised = 'NULL';

UPDATE
    layoffs_staging_2
SET
    `date` = NULL
WHERE
    `date` = ''
    OR `date` = 'NULL';

UPDATE
    layoffs_staging_2
SET
    date_added = NULL
WHERE
    date_added = ''
    OR date_added = 'NULL';

-- Smart Date Conversion for 'date' column
UPDATE
    layoffs_staging_2
SET
    `date` = STR_TO_DATE(`date`, '%Y-%m-%d')
WHERE
    `date` IS NOT NULL
    AND `date` LIKE '%-%';

UPDATE
    layoffs_staging_2
SET
    `date` = STR_TO_DATE(`date`, '%m/%d/%Y')
WHERE
    `date` IS NOT NULL
    AND `date` LIKE '%/%';

-- Smart Date Conversion for 'date_added' column
UPDATE
    layoffs_staging_2
SET
    `date_added` = STR_TO_DATE(`date_added`, '%Y-%m-%d')
WHERE
    `date_added` IS NOT NULL
    AND `date_added` LIKE '%-%';

UPDATE
    layoffs_staging_2
SET
    `date_added` = STR_TO_DATE(`date_added`, '%m/%d/%Y')
WHERE
    `date_added` IS NOT NULL
    AND `date_added` LIKE '%/%';

-- @block
-- ------------------------------------------------------------------------------
-- STEP 4: HANDLE MISSING DATA (Self-Join)
-- Purpose: Populate missing 'industry' data where possible by referencing other 
-- rows with the same company information.
-- ------------------------------------------------------------------------------
UPDATE
    layoffs_staging_2 t1
    JOIN layoffs_staging_2 t2 ON t1.company = t2.company
    AND t1.location = t2.location
SET
    t1.industry = t2.industry
WHERE
    t1.industry IS NULL
    AND t2.industry IS NOT NULL;

-- @block
-- ------------------------------------------------------------------------------
-- STEP 5: FINALIZE DATA TYPES & REMOVE UNRECOVERABLE ROWS
-- Purpose: Create the final table with proper datatypes (DOUBLE, DATE, DATETIME) 
-- and remove rows that lack essential metrics.
-- ------------------------------------------------------------------------------
DROP TABLE IF EXISTS layoffs_staging_3;

CREATE TABLE layoffs_staging_3 (
    `company` TEXT,
    `location` TEXT,
    `total_laid_off` DOUBLE DEFAULT NULL,
    `date` DATE DEFAULT NULL,
    `percentage_laid_off` TEXT,
    `industry` TEXT,
    `source` TEXT,
    `stage` TEXT,
    `funds_raised` DOUBLE DEFAULT NULL,
    `country` TEXT,
    `date_added` DATETIME DEFAULT NULL,
    `row_num` INT
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;

-- Move data and cast Text to correct Datatypes securely
INSERT INTO
    layoffs_staging_3
SELECT
    `company`,
    `location`,
    CAST(`total_laid_off` AS DOUBLE),
    CAST(`date` AS DATE),
    `percentage_laid_off`,
    `industry`,
    `source`,
    `stage`,
    CAST(`funds_raised` AS DOUBLE),
    `country`,
    CAST(`date_added` AS DATETIME),
    `row_num`
FROM
    layoffs_staging_2;

-- Delete unrecoverable rows
DELETE FROM
    layoffs_staging_3
WHERE
    total_laid_off IS NULL
    AND percentage_laid_off IS NULL;

-- Drop the helper column
ALTER TABLE
    layoffs_staging_3 DROP COLUMN row_num;

-- @block
-- ==============================================================================
-- FINAL CHECK: View the fully cleaned dataset
-- ==============================================================================
SELECT
    *
FROM
    layoffs_staging_3;
