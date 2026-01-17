drop table if exists GoogleAds;

create table GoogleAds(
Ad_ID VARCHAR(210),
Campaign_Name VARCHAR(60),
Clicks INTEGER,
Impressions INTEGER,
Cost FLOAT,
Leads INTEGER,
Conversions INTEGER,
"Conversion Rate" FLOAT,
Sale_Amount INTEGER,
Ad_Date DATE,
Location VARCHAR(50),
Device VARCHAR(30),
Keyword VARCHAR(60)
)

-- data exploration

-- count of rows
SELECT COUNT(*) FROM googleads;

--sample data
SELECT * FROM googleads
LIMIT 10;

-- null values

SELECT * FROM googleads
WHERE ad_id IS NULL
OR
campaign_name IS NULL
OR
clicks IS NULL
OR
impressions IS NULL
OR
cost IS NULL
OR
leads IS NULL
OR
conversions IS NULL
OR
"Conversion Rate" IS NULL
OR
sale_amount IS NULL
OR
ad_date IS NULL
OR
location IS NULL
OR
device IS NULL
OR
keyword IS NULL;

--campaign cost vs. Return(ROI)

SELECT ad_id, cost, sale_amount,
( (sale_amount - cost) / cost) * 100 AS ROI_percentage
FROM googleads;

-- overall campaign cost vs. Return(ROI)

SELECT SUM(cost) AS Total_Campaign_Cost,
SUM(sale_amount) AS Total_return_Amount,
((SUM(sale_amount) - SUM(cost)) / SUM(cost)) * 100 AS Total_Return_ROI 
FROM googleads;

--click-through rates (CTR) by device or location

SELECT device, location,
SUM(clicks) AS total_clicks,
SUM(impressions) AS total_impressions,
ROUND((SUM(clicks)::NUMERIC / NULLIF(SUM(impressions), 0)) * 100, 2) AS ctr_percentage
FROM googleads
GROUP BY device, location;

--keyword performance vs. conversions

SELECT keyword,
SUM(impressions) AS total_impressions,
SUM(clicks) AS total_clicks,
SUM(conversions) AS total_conversions,
SUM(cost) AS total_cost
FROM googleads
GROUP BY keyword
ORDER BY total_conversions DESC;