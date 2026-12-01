-- 1. فحص القيم الفارغة (NULLs) في الأعمدة الحساسة
SELECT 
    'secondary_sales' AS table_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE price_usd IS NULL OR price_usd <= 0) AS invalid_prices,
    COUNT(*) FILTER (WHERE floor IS NULL) AS missing_floors_villas,
    COUNT(*) FILTER (WHERE property_category = 'apartment' AND floor IS NULL) AS apartments_missing_floor
FROM secondary_sales
UNION ALL
SELECT 
    'area_prices_monthly',
    COUNT(*),
    COUNT(*) FILTER (WHERE secondary_price_per_sqft_usd IS NULL),
    COUNT(*) FILTER (WHERE offplan_price_per_sqft_usd IS NULL) AS non_freehold_nulls,
    0
FROM area_prices_monthly;

-- 2. فحص محطات المترو اللي موجودة في المبيعات ومش موجودة في جدول المترو الأصلي (Orphan Keys)
SELECT DISTINCT s.metro_station, s.metro_line, COUNT(*) AS listings_count
FROM (
    SELECT metro_station, metro_line FROM secondary_sales
    UNION ALL
    SELECT metro_station, metro_line FROM off_plan
    UNION ALL
    SELECT metro_station, metro_line FROM rentals
) s
LEFT JOIN metro_stations m ON s.metro_station = m.station_name
WHERE m.station_name IS NULL
GROUP BY 1, 2
ORDER BY listings_count DESC;

-- 3. فحص القيم المتطرفة (Outliers) في المسافة للمترو والأسعار
SELECT 
    MIN(metro_distance_min) AS min_metro_min,
    MAX(metro_distance_min) AS max_metro_min,
    ROUND(AVG(metro_distance_min), 1) AS avg_metro_min,
    MIN(price_per_sqft_usd) AS min_sqft_usd,
    MAX(price_per_sqft_usd) AS max_sqft_usd
FROM secondary_sales;