# 🏙️ Egypt Real Estate Market Intelligence
Greater Cairo & Alexandria | Last 6 Months

## 📌 Project Overview

- This project provides an end-to-end analytical view of the Egyptian residential real estate market, focusing on Greater Cairo and Alexandria using recent online listings data.

- The goal is to move beyond simple averages and answer real market questions through:

- Robust KPIs (medians, indices, trends)

- District-level benchmarking

- Drill-through validation down to individual listings

- The result is an interactive Power BI dashboard supported by SQL Server modeling and data cleaning.

## 🎯 Business Questions

- How is the residential market trending over time?

- How do Cairo and Alexandria compare in pricing and supply?

- Which districts trade at a premium or discount within the same governorate?

- How do property types differ in price and size?

- How can insights be validated down to the individual listing level?

## 📊 Key KPIs

- Total Listings

- Median Price (EGP)

- Median Price per sqm (PPM)

- Average Area (sqm)

- Month-over-Month (MoM) Change %

- District Price Index %
(District Median PPM vs Governorate Median PPM)

## 🧠 Methodology

- Used median-based metrics instead of averages to reduce the impact of outliers.

- Standardized property types and cleaned missing values using Power Query.

- Calculated Price per sqm (PPM) for unit-level comparison.

- Applied a minimum listing count threshold to ensure reliable district benchmarking.

- Designed drill-through pages to analyze property types and individual units.

- Added direct listing URLs to validate insights against real market ads.

## 🛠 Tools & Technologies

- SQL Server – data storage, KPI queries, validation

- Power Query – data cleaning & transformation

- Power BI – DAX measures, interactive dashboard, drill-through, tooltips

- Python (Jupyter Notebook) – data scraping & preprocessing

## 🧭 Dashboard Structure

1 Interface (Landing Page)

- High-level KPIs and navigation

2 Market Pulse

- Median PPM trend

- Cairo vs Alexandria comparison

- Market momentum indicators

2 District Benchmarking

- District-level pricing comparison

- Premium vs Discount districts

- Listing count threshold control

3 Property Type Analysis (Drill-through)

- Area vs Price relationship

- Property type comparison

- Individual listing table with direct URLs

## 📈 Key Insights

- Cairo leads in pricing and momentum, while Alexandria remains more affordable.

- Significant price variation exists within the same governorate.

- District-level benchmarking reveals hidden premiums and discounts.

- Larger units command higher prices, but PPM varies strongly by property type.

- Drill-through validation improves trust in aggregated insights.

## ⚠️ Notes & Limitations

- Prices represent asking prices, not final transaction values.

- Some listing attributes may be missing or inconsistently reported.

- Current scope covers Cairo and Alexandria only.

## 🚀 Future Enhancements

- Automated monthly refresh to capture seasonality

- Expansion to additional governorates

- Deal Finder module for identifying underpriced listings

- Predictive pricing models based on unit attributes

👤 Author

Ahmed Mahmoud
Data Analyst | SQL • Power BI • Analytics