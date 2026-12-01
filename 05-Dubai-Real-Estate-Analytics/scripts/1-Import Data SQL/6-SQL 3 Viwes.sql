-- =========================================================================
-- View 1: دمج متوسط أسعار البيع مع الإيجار لكل منطقة في كل سنة ونوع عقار
-- =========================================================================
CREATE OR REPLACE VIEW vw_investment_yield_matrix AS
WITH sales_agg AS (
    SELECT 
        community,
        zone,
        is_freehold,
        property_category,
        property_type,
        bedrooms,
        EXTRACT(YEAR FROM date_listed)::INT AS listing_year,
        COUNT(id) AS sales_listings_count,
        ROUND(AVG(area_sqft), 0) AS avg_sale_area_sqft,
        ROUND(AVG(price_usd), 0) AS avg_sale_price_usd,
        ROUND(AVG(price_per_sqft_usd), 2) AS avg_sale_price_sqft_usd
    FROM secondary_sales
    GROUP BY 1, 2, 3, 4, 5, 6, 7
),
rentals_agg AS (
    SELECT 
        community,
        property_type,
        EXTRACT(YEAR FROM date_listed)::INT AS listing_year,
        COUNT(id) AS rental_listings_count,
        ROUND(AVG(area_sqft), 0) AS avg_rent_area_sqft,
        ROUND(AVG(annual_rent_usd), 0) AS avg_annual_rent_usd,
        ROUND(AVG(rent_per_sqft_usd), 2) AS avg_rent_sqft_usd
    FROM rentals
    WHERE contract_type = 'yearly' -- نوحد المقارنة على العقود السنوية فقط لدقة العائد
    GROUP BY 1, 2, 3
)
SELECT 
    s.community,
    s.zone,
    s.is_freehold,
    s.property_category,
    s.property_type,
    s.bedrooms,
    s.listing_year,
    s.sales_listings_count,
    r.rental_listings_count,
    s.avg_sale_price_usd,
    r.avg_annual_rent_usd,
    s.avg_sale_price_sqft_usd,
    r.avg_rent_sqft_usd,
    -- 1. العائد الإيجاري الإجمالي على مستوى العقار (Gross Rental Yield %)
    ROUND((r.avg_annual_rent_usd / NULLIF(s.avg_sale_price_usd, 0)) * 100, 2) AS gross_rental_yield_pct,
    -- 2. العائد الإيجاري المعياري لكل قدم مربع (الأدق علمياً لأنه يلغي فروق المساحات)
    ROUND((r.avg_rent_sqft_usd / NULLIF(s.avg_sale_price_sqft_usd, 0)) * 100, 2) AS sqft_rental_yield_pct,
    -- 3. عدد سنوات استرداد رأس المال من الإيجار (Price-to-Rent Ratio / Payback Years)
    ROUND(s.avg_sale_price_usd / NULLIF(r.avg_annual_rent_usd, 0), 1) AS payback_years
FROM sales_agg s
INNER JOIN rentals_agg r 
    ON s.community = r.community 
    AND s.property_type = r.property_type 
    AND s.listing_year = r.listing_year;


-- =========================================================================
-- View 2: مقارنة أسعار السوق الثانوي (الجاهز) مقابل الأوف بلان (تحت الإنشاء)
-- =========================================================================
CREATE OR REPLACE VIEW vw_offplan_vs_secondary AS
WITH sec_summary AS (
    SELECT 
        community,
        zone,
        property_category,
        property_type,
        EXTRACT(YEAR FROM date_listed)::INT AS listing_year,
        COUNT(id) AS secondary_volume,
        ROUND(AVG(price_per_sqft_usd), 2) AS sec_price_sqft_usd,
        ROUND(AVG(price_usd), 0) AS sec_avg_price_usd
    FROM secondary_sales
    WHERE is_freehold = TRUE
    GROUP BY 1, 2, 3, 4, 5
),
off_summary AS (
    SELECT 
        community,
        property_type,
        developer_tier,
        EXTRACT(YEAR FROM date_listed)::INT AS listing_year,
        COUNT(id) AS offplan_volume,
        ROUND(AVG(price_per_sqft_usd), 2) AS offplan_price_sqft_usd,
        ROUND(AVG(price_usd), 0) AS offplan_avg_price_usd
    FROM off_plan
    GROUP BY 1, 2, 3, 4
)
SELECT 
    s.community,
    s.zone,
    s.property_category,
    s.property_type,
    s.listing_year,
    o.developer_tier,
    s.secondary_volume,
    o.offplan_volume,
    s.sec_price_sqft_usd,
    o.offplan_price_sqft_usd,
    -- نسبة علاوة الأوف بلان فوق سعر العقار الجاهز (%)
    ROUND(((o.offplan_price_sqft_usd - s.sec_price_sqft_usd) / NULLIF(s.sec_price_sqft_usd, 0)) * 100, 2) AS offplan_premium_pct
FROM sec_summary s
INNER JOIN off_summary o
    ON s.community = o.community
    AND s.property_type = o.property_type
    AND s.listing_year = o.listing_year;


-- =========================================================================
-- View 3: جدول المبيعات الموحد (Master Sales View) للخرائط والتحليل الشامل
-- =========================================================================
CREATE OR REPLACE VIEW vw_master_all_sales AS
SELECT 
    id,
    'Secondary (Ready)' AS market_segment,
    date_listed,
    EXTRACT(YEAR FROM date_listed)::INT AS listing_year,
    community,
    zone,
    is_freehold,
    lat,
    lon,
    property_category,
    property_type,
    bedrooms,
    area_sqft,
    view,
    metro_station,
    metro_line,
    metro_distance_min,
    to_burj_khalifa_km,
    price_usd,
    price_per_sqft_usd,
    mortgage_rate_at_listing,
    NULL::VARCHAR AS developer,
    NULL::VARCHAR AS developer_tier,
    NULL::VARCHAR AS payment_plan
FROM secondary_sales
UNION ALL
SELECT 
    id,
    'Off-Plan (Under Construction)' AS market_segment,
    date_listed,
    EXTRACT(YEAR FROM date_listed)::INT AS listing_year,
    community,
    zone,
    TRUE AS is_freehold, -- كل عقارات الأوف بلان في دبي تملك حر قانونياً
    lat,
    lon,
    property_category,
    property_type,
    bedrooms,
    area_sqft,
    view,
    metro_station,
    metro_line,
    metro_distance_min,
    to_burj_khalifa_km,
    price_usd,
    price_per_sqft_usd,
    mortgage_rate_at_listing,
    developer,
    developer_tier,
    payment_plan
FROM off_plan;

-- ==============================================================================================

-- أعلى 10 مناطق في دبي من حيث العائد الإيجاري للشقق الغرفة وصالة (1BR) في 2025
SELECT community, zone, avg_sale_price_usd, avg_annual_rent_usd, sqft_rental_yield_pct, payback_years
FROM vw_investment_yield_matrix
WHERE listing_year = 2025 AND property_type = '1BR' AND sales_listings_count >= 5
ORDER BY sqft_rental_yield_pct DESC
LIMIT 10;