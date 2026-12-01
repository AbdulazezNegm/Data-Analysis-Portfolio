-- مسح الجداول القديمة لو كنت جربت تكريتها قبل كدة عشان نبدأ على نضافة
DROP TABLE IF EXISTS secondary_sales CASCADE;
DROP TABLE IF EXISTS off_plan CASCADE;
DROP TABLE IF EXISTS rentals CASCADE;
DROP TABLE IF EXISTS area_prices_monthly CASCADE;
DROP TABLE IF EXISTS metro_stations CASCADE;

-- ==========================================================
-- 1. جدول: area_prices_monthly.csv (13 عمود بنفس الترتيب)
-- ==========================================================
CREATE TABLE area_prices_monthly (
    year_month VARCHAR(10),
    community VARCHAR(100),
    zone VARCHAR(100),
    is_freehold BOOLEAN,
    secondary_price_per_sqft_usd NUMERIC(12, 2),
    secondary_price_per_m2_usd NUMERIC(12, 2),
    offplan_price_per_sqft_usd NUMERIC(12, 2),
    rental_price_per_sqft_annual_usd NUMERIC(12, 2),
    n_listings_secondary INT,
    n_listings_offplan INT,
    n_listings_rental INT,
    cbuae_base_rate_pct NUMERIC(6, 2),
    avg_mortgage_rate_pct NUMERIC(6, 2),
    PRIMARY KEY (year_month, community)
);

-- ==========================================================
-- 2. جدول: metro_stations.csv (6 أعمدة بنفس الترتيب)
-- ==========================================================
CREATE TABLE metro_stations (
    station_name VARCHAR(100) PRIMARY KEY,
    line VARCHAR(30),
    lat NUMERIC(10, 6),
    lon NUMERIC(10, 6),
    year_opened INT,
    to_burj_khalifa_km NUMERIC(8, 2)
);

-- ==========================================================
-- 3. جدول: off_plan.csv (28 عمود بنفس الترتيب)
-- ==========================================================
CREATE TABLE off_plan (
    id VARCHAR(30) PRIMARY KEY,
    date_listed DATE,
    project_id VARCHAR(30),
    project_name VARCHAR(150),
    developer VARCHAR(100),
    developer_tier VARCHAR(30),
    community VARCHAR(100),
    zone VARCHAR(100),
    lat NUMERIC(10, 6),
    lon NUMERIC(10, 6),
    property_category VARCHAR(50),
    property_type VARCHAR(50),
    bedrooms INT,
    area_sqft NUMERIC(12, 2),
    area_m2 NUMERIC(12, 2),
    view VARCHAR(50),
    launch_year INT,
    handover_year INT,
    total_project_units INT,
    payment_plan VARCHAR(50),
    metro_station VARCHAR(100),
    metro_line VARCHAR(30),
    metro_distance_min NUMERIC(8, 2),
    to_burj_khalifa_km NUMERIC(8, 2),
    price_usd BIGINT,
    price_per_sqft_usd NUMERIC(12, 2),
    price_per_m2_usd NUMERIC(12, 2),
    mortgage_rate_at_listing NUMERIC(6, 2)
);

-- ==========================================================
-- 4. جدول: rentals.csv (24 عمود بنفس الترتيب)
-- ==========================================================
CREATE TABLE rentals (
    id VARCHAR(30) PRIMARY KEY,
    date_listed DATE,
    community VARCHAR(100),
    zone VARCHAR(100),
    lat NUMERIC(10, 6),
    lon NUMERIC(10, 6),
    property_category VARCHAR(50),
    property_type VARCHAR(50),
    bedrooms INT,
    area_sqft NUMERIC(12, 2),
    area_m2 NUMERIC(12, 2),
    view VARCHAR(50),
    furnishing VARCHAR(50),
    chiller_included BOOLEAN,
    parking_spaces INT,
    metro_station VARCHAR(100),
    metro_line VARCHAR(30),
    metro_distance_min NUMERIC(8, 2),
    to_burj_khalifa_km NUMERIC(8, 2),
    contract_type VARCHAR(50),
    n_cheques INT,
    annual_rent_usd BIGINT,
    rent_per_sqft_usd NUMERIC(12, 2),
    rent_per_m2_usd NUMERIC(12, 2)
);

-- ==========================================================
-- 5. جدول: secondary_sales.csv (29 عمود بنفس الترتيب)
-- ==========================================================
CREATE TABLE secondary_sales (
    id VARCHAR(30) PRIMARY KEY,
    date_listed DATE,
    community VARCHAR(100),
    zone VARCHAR(100),
    is_freehold BOOLEAN,
    lat NUMERIC(10, 6),
    lon NUMERIC(10, 6),
    property_category VARCHAR(50),
    property_type VARCHAR(50),
    bedrooms INT,
    area_sqft NUMERIC(12, 2),
    area_m2 NUMERIC(12, 2),
    floor NUMERIC(6, 1),          -- NUMERIC لأن الداتا فيها 11.0 و 43.0
    total_floors NUMERIC(6, 1),   -- NUMERIC لأن الداتا فيها 20.0 و 60.0
    year_built INT,
    view VARCHAR(50),
    furnishing VARCHAR(50),
    condition VARCHAR(50),
    parking_spaces INT,
    chiller_included BOOLEAN,
    metro_station VARCHAR(100),
    metro_line VARCHAR(30),
    metro_distance_min NUMERIC(8, 2),
    metro_distance_type VARCHAR(30),
    to_burj_khalifa_km NUMERIC(8, 2),
    price_usd BIGINT,
    price_per_sqft_usd NUMERIC(12, 2),
    price_per_m2_usd NUMERIC(12, 2),
    mortgage_rate_at_listing NUMERIC(6, 2)
);