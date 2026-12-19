# Vegetable Market Price Trends Analysis Using Pandas and SQL

## Project Overview
This project explores agricultural commodity prices reported across markets in Hyderabad, Telangana. Python (Pandas) was used to inspect and prepare the data, and MySQL was used to investigate market and commodity price patterns.

Although the repository title emphasizes vegetables, the source dataset also contains fruits, flowers, and other agricultural commodities. Results calculated across all commodities should not be interpreted as vegetable-only findings.

## Objectives
- Explore commodity prices across markets and time.
- Compare average modal prices across markets and commodities.
- Identify monthly and quarterly price patterns.
- Examine differences by commodity grade and variety.
- Present findings through SQL queries and documented results.

## Dataset
- **Records:** 43,847 (reported during initial exploration)
- **Markets:** 10
- **Commodities:** 80 in the source data
- **Reported date range:** December 1, 2025 to December 1, 2026
- **Columns:** `Arrival_Date`, `Commodity`, `Commodity_Code`, `District`, `Grade`, `Market`, `Max_Price`, `Min_Price`, `Modal_Price`, `State`, `Variety`

The data includes different grades and varieties. Market records are observations, not verified sales volumes or transaction counts.

## Tools
- **Python / Pandas:** Data inspection and cleaning
- **MySQL:** SQL queries and analysis

## Data Preparation
- Inspected data types, missing values, and duplicate records.
- Converted `Arrival_Date` to a date/time type.
- Checked zero prices and investigated extreme price values.
- Reviewed potentially inconsistent commodity names. Similar names were not automatically merged because distinct commodity codes were observed.
- Imported the prepared data into a MySQL table named `cleaned_market`.

## SQL Analysis
Analysis questions included:
1. Which market has the highest and lowest average modal price?
2. How many distinct commodities are reported in each market?
3. Which market has the most records?
4. Which commodities have the highest and lowest average modal prices?
5. Which commodities appear most frequently?
6. Which commodities have the largest observed within-record price spread?
7. How do average prices vary by month and quarter?
8. How do prices differ across grades and varieties?
9. Which markets have higher or more stable observed prices for individual commodities?

## Selected Findings
The following are findings reported from SQL exploration, not causal conclusions:
- **Gudimalkapur APMC:** Highest overall average modal price, approximately **₹6,051.75**.
- **Bowenpally APMC:** Lowest overall average modal price, approximately **₹2,076.08**, and the most records (**12,383**).
- **Gaddiannaram APMC:** Most distinct commodities (**43**), followed by Gudimalkapur APMC (**41**).
- **Kankambra:** Highest commodity-level average modal price, approximately **₹50,515.16**.
- **Pineapple:** Lowest commodity-level average modal price, approximately **₹290.41**.
- **Brinjal:** Most frequently reported commodity (**2,162 records**).
- **December:** Highest overall monthly average modal price in the month-number aggregation, approximately **₹5,211.67**.
- **Q4:** Highest quarterly average modal price, approximately **₹4,455.78**.

**Important:** Average prices across markets may reflect different commodity mixes, grades, varieties, reporting frequency, and price units. More records do not necessarily mean more trading volume. A high within-record price spread is not by itself evidence of time-series volatility.

## Limitations
- Market averages are not adjusted for differences in commodity mix, grade, or variety.
- The data does not establish actual traded quantities, transport costs, or farmer profits.
- Unusually high or low prices require further verification, including price units.
- Monthly aggregates across multiple calendar years should not be treated as a single uninterrupted annual trend.
- This repository does **not** claim a validated forecasting model or tested farmer recommendation system.

## Future Improvements
- Compare the same commodity and grade across markets.
- Validate price units and extreme observations.
- Build and evaluate a simple price forecasting baseline.
- Explore market recommendations using explicit assumptions for transport costs and spoilage risk.

## Author
**Erram Prasanth**  
Data Analyst Portfolio Project
