-- ==============================================================================
-- PROJECT: Exploratory Data Analysis (EDA)
-- DATASET: Layoffs (Cleaned Data -> layoffs_staging_3)
-- OBJECTIVE: Comprehensive exploration of layoffs across companies, industries, 
--            locations, and funding stages.
-- ==============================================================================
-- @block
-- ------------------------------------------------------------------------------
-- PART 1: OVERALL METRICS & EXTREMES
-- Purpose: Understand the boundaries of the dataset and significant events.
-- ------------------------------------------------------------------------------
-- 1.1: Maximum layoffs in a single event and highest percentage
SELECT
  MAX(total_laid_off) AS max_laid_off,
  MAX(percentage_laid_off) AS max_percentage
FROM
  layoffs_staging_3;

-- @block
-- 1.2: The "Total Failures" - Companies that laid off 100% of their workforce.
-- Filtering out rows with no funding data to focus on major collapses.
SELECT
  company,
  industry,
  country,
  total_laid_off,
  funds_raised AS funds_raised_millions,
  stage
FROM
  layoffs_staging_3
WHERE
  percentage_laid_off = 1
  AND funds_raised IS NOT NULL
ORDER BY
  funds_raised DESC;

-- @block
-- 1.3: The exact timeframe of the dataset
SELECT
  MIN(`date`) AS earliest_layoff,
  MAX(`date`) AS latest_layoff
FROM
  layoffs_staging_3;

-- @block
-- ------------------------------------------------------------------------------
-- PART 2: DIMENSIONAL AGGREGATIONS (Who, Where, and What Context)
-- Purpose: Deep dive into specific categories to see the distribution of layoffs.
-- ------------------------------------------------------------------------------
-- 2.1: By Country - Total laid off, total companies affected, and average percentage.
SELECT
  country,
  SUM(total_laid_off) AS total_laid_off,
  COUNT(DISTINCT company) AS companies_affected,
  ROUND(AVG(percentage_laid_off) * 100, 2) AS avg_percentage_laid_off
FROM
  layoffs_staging_3
GROUP BY
  country
ORDER BY
  total_laid_off DESC;

-- @block
-- 2.2: By Industry - Total laid off and total funds raised by these industries.
-- Helps answer: Did well-funded industries still suffer heavy layoffs?
SELECT
  industry,
  SUM(total_laid_off) AS total_laid_off,
  ROUND(AVG(percentage_laid_off) * 100, 2) AS avg_percentage_laid_off,
  SUM(funds_raised) AS total_funds_raised_millions
FROM
  layoffs_staging_3
GROUP BY
  industry
ORDER BY
  total_laid_off DESC;

-- @block
-- 2.3: By Location (City/Hub) - Identifying the hardest-hit tech hubs globally.
SELECT
  location,
  country,
  SUM(total_laid_off) AS total_laid_off
FROM
  layoffs_staging_3
GROUP BY
  location,
  country
ORDER BY
  total_laid_off DESC
LIMIT
  20;

-- @block
-- 2.4: By Company Stage (e.g., Post-IPO vs. Series A/B)
-- Were established public companies hit harder than early-stage startups?
SELECT
  stage,
  SUM(total_laid_off) AS total_laid_off,
  COUNT(DISTINCT company) AS companies_affected
FROM
  layoffs_staging_3
WHERE
  stage IS NOT NULL
  AND stage != 'Unknown'
GROUP BY
  stage
ORDER BY
  total_laid_off DESC;

-- @block
-- ------------------------------------------------------------------------------
-- PART 3: TIME SERIES ANALYSIS
-- Purpose: Track the evolution of layoffs over time.
-- ------------------------------------------------------------------------------
-- 3.1: Total layoffs aggregated by Year
SELECT
  YEAR(`date`) AS layoff_year,
  SUM(total_laid_off) AS total_laid_off
FROM
  layoffs_staging_3
WHERE
  YEAR(`date`) IS NOT NULL
GROUP BY
  YEAR(`date`)
ORDER BY
  layoff_year DESC;

-- @block
-- 3.2: Total layoffs aggregated by Year and Month
SELECT
  SUBSTRING(`date`, 1, 7) AS layoff_month,
  SUM(total_laid_off) AS total_laid_off
FROM
  layoffs_staging_3
WHERE
  SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY
  layoff_month
ORDER BY
  layoff_month ASC;

-- @block
-- ------------------------------------------------------------------------------
-- PART 4: ADVANCED SQL (Window Functions & CTEs)
-- Purpose: Complex calculations showcasing advanced SQL logic for the portfolio.
-- ------------------------------------------------------------------------------
-- 4.1: Rolling Total of layoffs per month (Cumulative sum over time)
WITH Rolling_Total AS (
  SELECT
    SUBSTRING(`date`, 1, 7) AS `month`,
    SUM(total_laid_off) AS total_off
  FROM
    layoffs_staging_3
  WHERE
    SUBSTRING(`date`, 1, 7) IS NOT NULL
  GROUP BY
    `month`
  ORDER BY
    1 ASC
)
SELECT
  `month`,
  total_off AS layoffs_in_month,
  SUM(total_off) OVER(
    ORDER BY
      `month`
  ) AS cumulative_rolling_total
FROM
  Rolling_Total;

-- @block
-- 4.2: Top 5 companies with the most layoffs strictly partitioned BY YEAR
WITH Company_Year (company, layoff_year, total_laid_off) AS (
  SELECT
    company,
    YEAR(`date`),
    SUM(total_laid_off)
  FROM
    layoffs_staging_3
  GROUP BY
    company,
    YEAR(`date`)
),
Company_Year_Rank AS (
  SELECT
    *,
    DENSE_RANK() OVER(
      PARTITION BY layoff_year
      ORDER BY
        total_laid_off DESC
    ) AS ranking
  FROM
    Company_Year
  WHERE
    layoff_year IS NOT NULL
)
SELECT
  *
FROM
  Company_Year_Rank
WHERE
  ranking <= 5;
