CREATE TABLE fashion AS
SELECT * 
FROM read_csv(
    '/Users/meatman/Downloads/02 - Is Everything Becoming Beige/Data/styles.csv',
    header = true,
    delim = ',',
    quote = '"',
    ignore_errors = true
);

SELECT COUNT(*) FROM fashion;

SELECT * FROM fashion LIMIT 10;

DESCRIBE fashion;

-- Distribution by year
SELECT year, COUNT(*) AS product_count
FROM fashion
GROUP BY year
ORDER BY year;

-- Distribution by product category
SELECT masterCategory, COUNT(*) AS product_count
FROM fashion
GROUP BY masterCategory
ORDER BY product_count DESC;

-- Distribution by colour
SELECT baseColour, COUNT(*) AS product_count
FROM fashion
GROUP BY baseColour
ORDER BY product_count DESC;

-- Data Quality Checks

-- Missing values in relevant columns
SELECT
    COUNT(*) - COUNT(id) AS missing_id,
    COUNT(*) - COUNT(gender) AS missing_gender,
    COUNT(*) - COUNT(masterCategory) AS missing_category,
    COUNT(*) - COUNT(articleType) AS missing_type,
    COUNT(*) - COUNT(baseColour) AS missing_colour,
    COUNT(*) - COUNT(year) AS missing_year,
    COUNT(*) - COUNT(season) AS missing_season
FROM fashion;

-- Duplicate product IDs
SELECT COUNT(*) - COUNT(DISTINCT id) AS duplicate_ids
FROM fashion;

-- Missing or invalid colour labels
SELECT baseColour, COUNT(*) AS product_count
FROM fashion
WHERE baseColour IS NULL
   OR TRIM(baseColour) IN ('', 'NA')
GROUP BY baseColour;

-- Data Cleaning

CREATE TABLE fashion_cleaned AS
SELECT *
FROM fashion
WHERE masterCategory = 'Apparel'
    AND year IS NOT NULL
    AND baseColour IS NOT NULL
    AND TRIM(baseColour) NOT IN ('', 'NA');


SELECT COUNT(*) FROM fashion_cleaned;

SELECT baseColour, COUNT(*) AS product_count
FROM fashion_cleaned
GROUP BY baseColour
ORDER BY product_count DESC;

-- Feature Engineering

CREATE TABLE fashion_analysis AS
SELECT *,
    CASE
        WHEN baseColour IN (
            'Beige', 'Cream', 'Brown', 'Tan',
            'Taupe', 'Nude', 'Skin', 'Khaki',
            'Coffee Brown', 'Mushroom Brown'
        ) THEN 'Warm Neutrals'

        WHEN baseColour IN (
            'Black', 'White', 'Grey', 'Charcoal',
            'Grey Melange', 'Off White', 'Navy Blue'
        ) THEN 'Classic Neutrals'

        ELSE 'Non-Neutrals'
    END AS colour_group
FROM fashion_cleaned;

SELECT
    colour_group,
    COUNT(*) AS product_count,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM fashion_analysis), 2)
        AS percentage
FROM fashion_analysis
GROUP BY colour_group
ORDER BY product_count DESC;

-- Colour trend over time

SELECT
    year,
    COUNT(*) AS total_products,
    ROUND(AVG(CASE
        WHEN colour_group = 'Warm Neutrals'
        THEN 1.0 ELSE 0 END) * 100, 2)
        AS warm_neutral_pct,
    ROUND(AVG(CASE
        WHEN colour_group = 'Classic Neutrals'
        THEN 1.0 ELSE 0 END) * 100, 2)
        AS classic_neutral_pct,
    ROUND(AVG(CASE
        WHEN colour_group = 'Non-Neutrals'
        THEN 1.0 ELSE 0 END) * 100, 2)
        AS non_neutral_pct
FROM fashion_analysis
GROUP BY year
ORDER BY year;

-- Colour distribution by gender

SELECT
    gender,
    colour_group,
    COUNT(*) AS product_count,
    ROUND(COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY gender), 2)
        AS percentage
FROM fashion_analysis
WHERE gender IN ('Men', 'Women')
GROUP BY gender, colour_group
ORDER BY gender, percentage DESC;

-- Colour distribution by season

SELECT
    season,
    colour_group,
    COUNT(*) AS product_count,
    ROUND(COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY season), 2)
        AS percentage
FROM fashion_analysis
WHERE season IS NOT NULL
GROUP BY season, colour_group
ORDER BY season, percentage DESC;

-- Warm neutrals by clothing type

SELECT
    articleType,
    COUNT(*) AS total_products,
    SUM(CASE
        WHEN colour_group = 'Warm Neutrals'
        THEN 1 ELSE 0 END) AS warm_neutral_count,
    ROUND(AVG(CASE
        WHEN colour_group = 'Warm Neutrals'
        THEN 1.0 ELSE 0 END) * 100, 2)
        AS warm_neutral_pct
FROM fashion_analysis
GROUP BY articleType
HAVING COUNT(*) >= 100
ORDER BY warm_neutral_pct DESC;

-- Export cleaned dataset

COPY fashion_analysis TO
'/Users/meatman/Downloads/02 - Is Everything Becoming Beige/Data/fashion_analysis.csv'
(HEADER, DELIMITER ',');