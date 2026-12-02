# Credit Card Spending Analysis SQL

## Executive Summary
Every card swipe tells a story about how India spends. This project analyzes more than 26,000 credit card transactions across cities, card tiers and spending categories to show where the money flows, who drives it, and when it moves.
It starts with the big picture: which cities anchor national spending and how much a few metros contribute. 

It then examines card tiers, their peak months and how fast each reaches ₹10 lakh in spend, before moving to everyday behavior: the categories that dominate, women's contribution to spending, weekday versus weekend patterns, and the card and category pairings growing fastest.
Built entirely in SQL Server, the project takes raw data from messy text columns to clean, typed tables and then to business-ready insights.

## Business Problem:

Credit card issuers collect millions of transaction records, but raw data alone doesn't show where to focus marketing, which customers to prioritize, or when to run campaigns. Without a structured analysis, spending patterns stay hidden: which cities generate the most revenue, how different card tiers behave over time, which expense categories are growing, and how habits differ by gender or between weekdays and weekends.
This project addresses that gap by analyzing credit card transactions across Indian cities to answer a core question: **where does the money flow, who drives it, and when does it move?**
The goal is to turn raw transaction records into clear, data-backed insights that help a card issuer:

- Prioritize high-value cities and customer segments
- Tailor offers to specific card tiers and spending categories
- Time campaigns around peak months and weekends
- Spot fast-growing category and card combinations early

<img width="1536" height="1024" alt="Modern Travel Planning Workspace" src="https://github.com/user-attachments/assets/191edae3-7e14-458e-976e-1f32b363ae54" />

## Methodology

- **Data preparation:** Downloaded the Kaggle credit card transactions dataset and standardized column names (lowercase, underscores for spaces). Imported it into SQL Server as `credit_card_transcations` with proper data types for dates, numbers and text instead of the default varchar.
- **Exploratory analysis:** Ran 4-6 profiling queries to understand the date range, cities, card types, expense categories and spend distribution, and documented the key findings.
- **Business analysis:** Answered the business questions using aggregations, CTEs and window functions (`RANK`, `ROW_NUMBER`, `SUM() OVER`, `LAG`), covering city-wise spend, cumulative thresholds, month-over-month growth and weekend behavior.

## Skills Used

- **SQL Server :** Database setup, data import and querying
- **Data cleaning and type conversion:** Standardizing column names and converting varchar fields to proper date, numeric and text types
- **Exploratory data analysis:** Profiling date ranges, cities, card types and expense categories
- **Aggregations and grouping:** `SUM`, `COUNT`, `AVG`, `GROUP BY` for city, card and category-level metrics
- **CTEs and subqueries:** Structuring multi-step logic into readable queries
- **Window functions:** `RANK`, `ROW_NUMBER`, `SUM() OVER` and `LAG` for rankings, cumulative totals and month-over-month growth
- **Date and time analysis:** Month extraction, weekend filtering and day-difference calculations
- **Business insight communication:** Translating query results into actionable findings

# Results Obtained

- **City-wise spend:** The top 5 cities, led by **Mumbai**, account for **14.15%** of total credit card spend, which shows **moderate** geographic concentration.
- **Peak months by card type:** Spend peaks in **March 2015** for Silver, **January 2015** for Gold, **August 2014** for Platinum and **December 2013** for Signature, with **Gold** recording the highest single-month spend of ₹**5,54,55,064**.
- **₹10 lakh milestone:** **Gold** crossed ₹10 lakh in cumulative spend first, on **04 October 2013**, while **Silver** took the longest.
- **Gold card insight:** **Dhamtari** has the lowest share of Gold card spend at **0.33%**, which points to a possible growth opportunity.
- **Expense patterns:** **Grocery** is the highest expense type in most cities, while **Entertainment** is the lowest.
- **Gender contribution:** Women account for **64%** of spend in **Bills**, the highest share among categories, and **49.3%** in **Entertainment**, the lowest.
- **Fastest growth:** The **Gold and Travel** combination saw the highest month-over-month growth in Jan 2014, at **87.9%**.
- **Weekend behavior:** **Sonepur** has the highest spend per transaction on weekends, at ₹**299905**.
- **Speed to 500 transactions:** **Bengaluru** reached its 500th transaction fastest, in **81** days after its first.

## Business Recommendations

1. **Focus on top-spending cities, starting with Mumbai:** The top 5 cities, led by Mumbai, contribute 14.15% of total spend. Concentration is moderate, so spend is spread widely. Prioritise merchant partnerships and campaigns in these cities for the highest return, while keeping a broader presence elsewhere.

2. **Grow Gold card share in weak markets:** Dhamtari has the lowest Gold share of spend at 0.33%. Gold upgrade offers or Gold-exclusive rewards could turn weak cities like this into growth markets. Gold also crossed ₹10 lakh first (4 October 2013) and recorded the highest single-month spend (₹5,54,55,064), so it is a proven high-value tier worth expanding.

3. **Time campaigns around each card's peak month:** Peaks differ by tier: Signature in December 2013, Platinum in August 2014, Gold in January 2015 and Silver in March 2015. Launch tier-specific offers just before each peak, and run retention offers in slower months.

4. **Build rewards around Grocery and look for gaps in Entertainment:** Grocery is the top expense type in most cities, so cashback and partner offers there will reach the most customers. Entertainment is the lowest, which suggests an under-tapped category where bundled offers could lift usage.

5. **Target female customers in Bills and Entertainment:** Women account for 64% of Bills spend, the highest share, so bill-payment rewards and autopay incentives can deepen engagement. Their share in Entertainment is 49.3%, the lowest, which shows how evenly spending is split there.

6. **Back fast-growing combinations early:** Gold and Travel grew 87.9% month over month in January 2014. Seasonal travel offers for Gold customers could capture this momentum, and similar high-growth pairings should be tracked before they plateau.

7. **Run weekend premium offers in high-ticket cities, cautiously:** Sonepur has the highest weekend spend per transaction, at ₹299,905. A figure this high may come from only a few large transactions. Check the transaction count before building a campaign around it, and use weekend premium offers where high ticket sizes hold across many transactions.

8. **Use Bengaluru as an adoption playbook:** Bengaluru reached its 500th transaction in just 81 days. Study what drove that quick uptake, such as merchant density or card penetration, and replicate it in newer markets.

<img width="1672" height="941" alt="Premium Credit Cards on Woodgrain" src="https://github.com/user-attachments/assets/445fcfd1-7447-41be-9cdb-9835521a5011" />

## Limitations

- **Limited time window:** The data covers October 2013 to May 2015, so the findings may not reflect current spending behavior, and seasonal patterns rest on only one or two cycles.
- **Small samples in some cities:** With around 986 cities in about 26,000 transactions, many cities have very few records. Results such as Dhamtari's low Gold share and Sonepur's high weekend spend per transaction may reflect small samples rather than real trends.
- **Missing customer context:** The dataset has no customer IDs, income, age or merchant details, so the analysis cannot separate repeat customers from one-off spenders or explain why spending differs.
- **Descriptive, not predictive:** The analysis explains what happened but does not forecast future spend or test whether the patterns are statistically significant.
- **Static data:** The analysis runs on a one-time snapshot, so it cannot reflect new transactions as they arrive.

## Next Steps

- **Build a Power BI dashboard:** Connect the SQL Server table to Power BI to track spend by city, card type, category and month, with filters and KPI cards. This would turn the project into a live monitoring tool once connected to a refreshing data source.
- **Run targeted marketing campaigns:** Use the city, card and category insights to design segment-specific offers, then A/B test them to measure the actual lift in spend.
- **Add forecasting:** Use Python and basic machine learning to predict monthly spend by card type and city, and to flag unusual spending spikes.
- **Segment customers:** With richer data, apply clustering to group customers by spending behavior and personalize offers.
- **Validate the outliers:** Add transaction counts and minimum-volume thresholds, for example only ranking cities with 100+ transactions, to make the city-level findings more reliable.

# Final Note

Thank you for taking the time to explore this project.

If you found it insightful or useful, please consider giving the repository a ⭐. It helps others discover the work and means a lot.

I'd also love to hear your feedback or suggestions on how to improve the analysis and make it more impactful. Feel free to open an issue, start a discussion, or connect with me on LinkedIn.

Happy analyzing! 

