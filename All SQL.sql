-- Question 1: Which countries have the highest and lowest GDP?
-- Run against global_economic_analysis.sqlite.
.headers on
.mode box

WITH extremes AS (
    SELECT MAX(gdp) AS highest_gdp, MIN(gdp) AS lowest_gdp
    FROM country_economics
    WHERE gdp IS NOT NULL
)
SELECT 'Highest GDP' AS result, country, ROUND(gdp, 2) AS gdp_usd
FROM country_economics
CROSS JOIN extremes
WHERE gdp = highest_gdp
UNION ALL
SELECT 'Lowest GDP' AS result, country, ROUND(gdp, 2) AS gdp_usd
FROM country_economics
CROSS JOIN extremes
WHERE gdp = lowest_gdp;

-- Question 2: Which countries have the highest unemployment rates?
-- Rates are stored as fractions, so multiply by 100 for percentages.
-- Run against global_economic_analysis.sqlite.
.headers on
.mode box

SELECT country, ROUND(unemployment_rate * 100, 2) AS unemployment_percent
FROM country_economics
WHERE unemployment_rate IS NOT NULL
ORDER BY unemployment_rate DESC
LIMIT 10;

-- Question 3: What relationship is observed between GDP and unemployment?
-- Pearson correlation ranges from -1 (negative) to +1 (positive).
-- Run against global_economic_analysis.sqlite.
.headers on
.mode box

WITH valid_pairs AS (
    SELECT gdp, unemployment_rate
    FROM country_economics
    WHERE gdp IS NOT NULL
      AND unemployment_rate IS NOT NULL
),
means AS (
    SELECT AVG(gdp) AS mean_gdp, AVG(unemployment_rate) AS mean_unemployment
    FROM valid_pairs
)
SELECT
    COUNT(*) AS countries_compared,
    ROUND(
        SUM((p.gdp - m.mean_gdp) * (p.unemployment_rate - m.mean_unemployment))
        / SQRT(
            SUM(POW(p.gdp - m.mean_gdp, 2))
            * SUM(POW(p.unemployment_rate - m.mean_unemployment, 2))
        ),
        4
    ) AS pearson_correlation
FROM valid_pairs AS p
CROSS JOIN means AS m;

-- Question 4: Compare labour force participation and tax indicators.
-- This selects the five countries with the largest GDP.
-- Rates are stored as fractions, so multiply by 100 for percentages.
-- Run against global_economic_analysis.sqlite.
.headers on
.mode box

SELECT
    country,
    ROUND(gdp, 2) AS gdp_usd,
    ROUND(labor_force_participation_pct * 100, 1) AS labor_force_participation_percent,
    ROUND(tax_revenue_pct * 100, 1) AS tax_revenue_percent,
    ROUND(total_tax_rate * 100, 1) AS total_tax_rate_percent
FROM country_economics
WHERE gdp IS NOT NULL
ORDER BY gdp DESC
LIMIT 5;

-- Question 5: Which countries rank in the top five for multiple indicators?
-- Indicators: GDP, unemployment, labour participation, tax revenue, total tax rate.
-- Run against global_economic_analysis.sqlite.
.headers on
.mode box

WITH ranked_indicators AS (
    SELECT country, 'GDP' AS indicator,
           RANK() OVER (ORDER BY gdp DESC) AS indicator_rank
    FROM country_economics
    WHERE gdp IS NOT NULL
    UNION ALL
    SELECT country, 'Unemployment' AS indicator,
           RANK() OVER (ORDER BY unemployment_rate DESC) AS indicator_rank
    FROM country_economics
    WHERE unemployment_rate IS NOT NULL
    UNION ALL
    SELECT country, 'Labour force participation' AS indicator,
           RANK() OVER (ORDER BY labor_force_participation_pct DESC) AS indicator_rank
    FROM country_economics
    WHERE labor_force_participation_pct IS NOT NULL
    UNION ALL
    SELECT country, 'Tax revenue' AS indicator,
           RANK() OVER (ORDER BY tax_revenue_pct DESC) AS indicator_rank
    FROM country_economics
    WHERE tax_revenue_pct IS NOT NULL
    UNION ALL
    SELECT country, 'Total tax rate' AS indicator,
           RANK() OVER (ORDER BY total_tax_rate DESC) AS indicator_rank
    FROM country_economics
    WHERE total_tax_rate IS NOT NULL
)
SELECT country, COUNT(*) AS top_five_indicator_count,
       GROUP_CONCAT(indicator, ', ') AS indicators
FROM ranked_indicators
WHERE indicator_rank <= 5
GROUP BY country
HAVING COUNT(*) > 1
ORDER BY top_five_indicator_count DESC, country;

-- Question 6: Which countries have GDP above US$1 trillion?
-- Run against global_economic_analysis.sqlite.
.headers on
.mode box

SELECT country, ROUND(gdp, 2) AS gdp_usd
FROM country_economics
WHERE gdp > 1000000000000
ORDER BY gdp DESC;

-- 7. Which countries have the highest labour force participation rates?
SELECT 
	TOP 1 Labor_force_participation,
	Country
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE Labor_force_participation IS NOT NULL
ORDER BY Labor_force_participation DESC;

-- 8. Which countries have negative CPI changes?
SELECT
	Country, CPI_Change
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE CPI_Change < 0
ORDER BY CPI_Change ASC;

-- 9. What is the average total tax rate across countries?
SELECT 
	AVG(Total_tax_rate) AS avg_tax_rate
FROM Global_Country_Information_Dataset_Clean_EXCEL;

-- 10. Which countries have the largest populations and highest population densities?
SELECT 
	Country,
	Population,
	Density
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE 
	Population IS NOT NULL
	AND Density IS NOT NULL
ORDER BY 
	Population DESC,
	Density DESC;

-- 11. Do the most populous countries also have the highest population density?
SELECT TOP 10 
	Country,
	Population,
	Density
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE 
	Population IS NOT NULL
	AND Density IS NOT NULL
ORDER BY Population DESC;

-- 12. Which countries have the highest urban population percentages?
SELECT 
	TOP 1 Urban_population_pct,
	Country
FROM Global_Country_Information_Dataset_Clean_EXCEL
ORDER BY Urban_population_pct DESC;

-- 13. How do population, density, and urbanisation vary across the dataset?
-- population
SELECT  MIN(CAST(REPLACE(population, ',', '') AS BIGINT)) AS min_population,
    	MAX(CAST(REPLACE(population, ',', '') AS BIGINT)) AS max_population,
    	MAX(CAST(REPLACE(population, ',', '') AS BIGINT)) - MIN(CAST(REPLACE(population, ',', '') AS BIGINT)) AS population_range,
    	ROUND(AVG(CAST(REPLACE(population, ',', '') AS BIGINT)), 2) AS avg_population
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE population IS NOT NULL AND population <> '';

-- density
SELECT  MIN(CAST(REPLACE(density, ',', '') AS REAL)) AS min_density,
    	MAX(CAST(REPLACE(density, ',', '') AS REAL)) AS max_density,
    	ROUND(MAX(CAST(REPLACE(density, ',', '') AS REAL)) - MIN(CAST(REPLACE(density, ',', '') AS REAL)), 2) AS density_range,
    	ROUND(AVG(CAST(REPLACE(density, ',', '') AS REAL)), 2) AS avg_density
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE density IS NOT NULL AND density <> '';

-- urbanisation
SELECT	MIN(CAST(REPLACE(urban_population_16, '%', '') AS REAL)) AS min_urbanisation_pct,
    	MAX(CAST(REPLACE(urban_population_16, '%', '') AS REAL)) AS max_urbanisation_pct,
    	MAX(CAST(REPLACE(urban_population_16, '%', '') AS REAL)) - MIN(CAST(REPLACE(urban_population_16, '%', '') AS REAL)) AS urbanisation_pct_range,
    	ROUND(AVG(CAST(REPLACE(urban_population_16, '%', '') AS REAL)), 2) AS avg_urbanisation_pct
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE urban_population_16 IS NOT NULL AND urban_population_16 <> '';

-- 14. What is the total population of all countries in the dataset?
SELECT SUM(CAST(REPLACE(population, ',', '') AS BIGINT)) AS total_population
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE population IS NOT NULL AND population <> '';
 
-- 15. Which countries have populations above the average?
SELECT 	country,
		population
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE CAST(REPLACE(population, ',', '') AS BIGINT) >
(
    SELECT AVG(CAST(REPLACE(population, ',', '') AS BIGINT))
    FROM Global_Country_Information_Dataset_Clean_EXCEL
  	WHERE population IS NOT NULL AND population <> ''
)
ORDER BY CAST(REPLACE(population, ',', '') AS BIGINT) DESC;

-- 16. What relationship exists between urbanisation and birth rates?
-- Visualize using scatter:
-- X-axis: Urban Population (%)
-- Y-axis: Birth Rate
SELECT 	country,
		CAST(REPLACE(urban_population_16, '%', '') AS REAL) AS urbanisation,
		birth_rate
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE urban_population_16 IS NOT NULL AND urban_population_16 <> ''
AND birth_rate IS NOT NULL AND birth_rate <> ''
ORDER BY urbanisation;

-- 17. Which countries have the largest rural populations?
SELECT 	country,
		CAST(REPLACE(Rural_Population, ',', '') AS BIGINT) AS rural_population
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE rural_population IS NOT NULL AND rural_population <> ''
ORDER BY rural_population DESC
LIMIT 10;

-- 18. Which countries have large land areas but relatively low population densities?
SELECT 	country,
		land_area_km2,
        density
FROM Global_Country_Information_Dataset_Clean_EXCEL
WHERE large_area_low_d = 'Yes'
ORDER By CAST(REPLACE(land_area_km2, ',', '') AS BIGINT) DESC;

