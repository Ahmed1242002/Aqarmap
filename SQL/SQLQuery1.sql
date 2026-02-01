/*******************************************************************************
   Project Name: Real estate Analysis
   Author:       Ahmed Mahmoud
   Database:     Aqarmap_DB
   Description:  Big Cairo &  Alex Analysis
   Date:         2026-01-28
*******************************************************************************/


/**********************************************

-- KPIS

************************************************/

-- -01 Total Listings Per Region 

Select 
	goverment  ,
	Count(*) AS [Listing_count]
From 
	Aqar 
Group by 
	goverment 


-- 02 Median Price (EGP)

Select 
	 
	DISTINCT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_egp) OVER () AS Median
From 
	Aqar 

 -- 3- Median Price per sqm (EGP/m²) 

Select 

	Distinct PERCENTILE_CONT(0.5) Within Group (Order by Price_Per_sqm_egp) Over ()  AS Median_Sqm
From 
	Aqar 


-- 4- Avg Area (sqm) 

Select 
	goverment ,
	Cast (AVG( area_sqm)AS int) AVG_Sqm
From 
	Aqar 
Group by 
	goverment
	 
-- 5- Avg Bedrooms / Avg Bathrooms 


Select 
	goverment ,
	Cast (AVG( bedrooms )AS int) AVG_bedrooms , 
	Cast (AVG( bathrooms )AS int) AVG_bathrooms  
	
From 
	Aqar  

Group by 
	goverment 

-- -6 Listings by Distric

Select 
	district_main_ar , 
	count(listing_url) AS [Listing_count]
	
From 
	Aqar  

Group by 
	district_main_ar 
Order by  
[Listing_count] DESC 


-- -7 Averge PPM by District

WITH x AS (
    SELECT
        goverment,
        district_main_ar,
        listing_url,
        Price_Per_sqm_egp
    FROM Aqar
    WHERE Price_Per_sqm_egp > 0
      AND district_main_ar IS NOT NULL
),
w AS (
    SELECT
        goverment,
        district_main_ar,
        COUNT(*) OVER (PARTITION BY goverment, district_main_ar) AS listings,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Price_Per_sqm_egp)
            OVER (PARTITION BY goverment, district_main_ar) AS median_ppm
    FROM x
)
SELECT DISTINCT
    goverment,
    district_main_ar,
    listings,
    median_ppm
FROM w
WHERE listings >= 30
ORDER BY median_ppm DESC;



-- 8 District Price Index 

WITH base AS (
    SELECT
        goverment,
        district_main_ar,
        Price_Per_sqm_egp
    FROM Aqar
    WHERE Price_Per_sqm_egp > 0
      AND district_main_ar IS NOT NULL
),
district AS (
    SELECT DISTINCT
        goverment,
        district_main_ar,
        COUNT(*) OVER (PARTITION BY goverment, district_main_ar) AS listings,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Price_Per_sqm_egp)
            OVER (PARTITION BY goverment, district_main_ar) AS district_median_ppm
    FROM base
),
gov AS (
    SELECT DISTINCT
        goverment,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Price_Per_sqm_egp)
            OVER (PARTITION BY goverment) AS gov_median_ppm
    FROM base
)
SELECT
    d.goverment,
    d.district_main_ar,
    d.listings,
    d.district_median_ppm,
    g.gov_median_ppm,
    CAST(d.district_median_ppm / NULLIF(g.gov_median_ppm,0) AS decimal(10,3)) AS price_index
FROM district d
JOIN gov g
  ON d.goverment = g.goverment
WHERE d.listings >= 30
ORDER BY price_index DESC;





-- Data Quality 


SELECT
    goverment,
    COUNT(*) AS total_listings,
    CAST(SUM(CASE WHEN floor IS NULL THEN 1 ELSE 0 END) * 1.0 / COUNT(*) AS decimal(10,4)) AS pct_missing_floor,
    CAST(SUM(CASE WHEN construction_year IS NULL THEN 1 ELSE 0 END) * 1.0 / COUNT(*) AS decimal(10,4)) AS pct_missing_year
FROM Aqar
GROUP BY goverment
ORDER BY total_listings DESC;
