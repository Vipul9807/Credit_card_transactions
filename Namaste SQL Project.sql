CREATE DATABASE credit_card_transcations;

USE credit_card_transcations;

-- Take a look at data from the basic queries writing

-- In Starting try to create a narative or a story what we will find in this project and showcase 
-- to the audience that non tech people can also understand

SELECT * FROM credit_card_info;

SELECT 
	MIN(transaction_date) AS min_date ,
	MAX(transaction_date) AS max_date
FROM	
	credit_card_info;

-- INPUT : We have date range of credit card transaction from 10-2013 to 05-2015

SELECT 
	DISTINCT card_type
FROM 
	credit_card_info;

-- INPUT : Silver, Signature, Gold, Platinum

SELECT 
	DISTINCT exp_type
FROM 
	credit_card_info;

-- Entertainment, Food, Bills, Fuel , Travel, Grocery

SELECT 
	DISTINCT city 
FROM 
	credit_card_info;

-- INPUT : We have around 986 city across India where the credit card transaction details has been taken.

SELECT	
	card_type,
	COUNT(card_type) AS number_of_cards 
FROM
	credit_card_info
GROUP BY card_type;

-- INPUT : Silver has MAX number of cards with 6840 and Platinum has MIN number of Cards 6398

-- As per the card type what are the number of card counts as per the given dataset.

SELECT 
	COUNT(city) AS count_city 
FROM 
	credit_card_info;

-- QUESTION NO 1 : Write a query to print top 5 cities with highest spends and their percentage contribution of total credit card spends.

-- GOOD QUESTION 

WITH  cte1 AS (
SELECT 
	city,
	SUM(amount) AS total_spend 
FROM 
	credit_card_info
GROUP BY city ),
cte2 AS (
SELECT 
	SUM(amount) AS total_amount
FROM 
	credit_card_info)
SELECT 
	TOP 5 cte1.*,
	ROUND(total_spend * 1.0/total_amount * 100,2) AS percentage_value
FROM 
	cte1 
	INNER JOIN 
	cte2 ON 1=1
ORDER BY total_spend DESC;
	

-- QUESTION NO 2 : Write a query to print highest spend month and amount spent in that month for each card type.

WITH CTE1 AS (
SELECT 
	card_type,
	DATEPART(year, transaction_date) AS year_extract,
	DATEPART(month, transaction_date) AS month_extract,
	SUM(amount) AS total_amount
FROM 
	credit_card_info
GROUP BY card_type, DATEPART(year, transaction_date), DATEPART(month, transaction_date))
SELECT 
	card_type,
	year_extract,
	month_extract,
	total_amount
FROM 
	(SELECT 
	*,
	RANK() OVER (PARTITION BY card_type ORDER BY total_amount DESC ) AS ranking 
FROM 
	CTE1) A 
WHERE ranking = 1 ;

-- QUESTION NO 3 : Write a query to print the transaction details(all columns from the table) for each card type when
-- it reaches a cumulative of 1000000 total spends(We should have 4 rows in the o/p one for each card type)

-- VERY GOOD QUESTION PRACTISE IT AGAIN 

WITH cte AS (
SELECT 
	*,
	SUM(amount) OVER (PARTITION BY card_type ORDER BY transaction_date,transaction_id) AS running_total
FROM 
	credit_card_info)	
SELECT 
	*
FROM 
	(SELECT 
		*,
		RANK() OVER (PARTITION BY card_type ORDER BY running_total) AS rank_transactions
	FROM 
		cte
	WHERE running_total >= 1000000) AS a 
WHERE rank_transactions = 1;

-- QUESTION NO 4 : Write a query to find city which had lowest percentage spend for gold card type

WITH CTE AS (
SELECT 
	city,
	card_type,
	SUM(amount) AS total_amount,
	SUM(CASE WHEN card_type = 'Gold' THEN amount END) AS gold_info
FROM 
	credit_card_info
GROUP BY city, card_type)
SELECT 
	TOP 1 city,
	ROUND(SUM(gold_info)*1.0/SUM(total_amount) * 100,2) AS gold_ratio
FROM 
	cte
GROUP BY city
HAVING SUM(gold_info) IS NOT NULL
ORDER BY gold_ratio;

--	QUESTION NO 5 : Write a query to print 3 columns:  city, highest_expense_type , lowest_expense_type (example format : Delhi , bills, Fuel)

-- GOOD QUESTION

WITH cte AS (
SELECT 
	city,
	exp_type,
	SUM(amount) AS total_amount 
FROM 
	credit_card_info
GROUP BY city, exp_type)
SELECT 
	city,
	MIN(CASE WHEN lowest_expense = 1 THEN exp_type END) AS lowest_expense_type,
	MAX(CASE WHEN highest_expense = 1 THEN exp_type END) AS highest_expense_type
FROM 
	(SELECT 
		*,
		RANK() OVER (PARTITION BY city ORDER BY total_amount DESC) AS highest_expense,
		RANK() OVER (PARTITION BY city ORDER BY total_amount ASC) AS lowest_expense
	FROM 
		cte) AS a 
GROUP BY city;
 
-- QUESTION NO 6 :  Write a query to find percentage contribution of spends by females for each expense type

SELECT 
	exp_type,
	SUM(CASE WHEN  gender = 'F' THEN amount ELSE 0 END)*1.0/SUM(amount)*100 AS pecentage_female_contribution
FROM 
	credit_card_info
GROUP BY exp_type
ORDER BY pecentage_female_contribution DESC;
	
-- QUESTION NO 7 : Which card and expense type combination saw highest month over month percent growth in Jan-2014

WITH cte AS (
SELECT 
	card_type,
	exp_type,
	DATEPART(YEAR, transaction_date) AS year_trans,
	DATEPART(MONTH,transaction_date) AS month_trans,
	SUM(amount) AS total_amount
FROM 
	credit_card_info
GROUP BY card_type, exp_type, DATEPART(YEAR, transaction_date),DATEPART(MONTH,transaction_date))
SELECT 
	TOP 1 *,
	ROUND((total_amount - previous_month_amount) * 1.0/previous_month_amount * 100,2) AS month_growth_percentage
FROM 
	(SELECT 
		*,
		LAG(total_amount,1) OVER(PARTITION BY card_type, exp_type ORDER BY year_trans, month_trans) AS previous_month_amount
	FROM 
		cte) AS a 
WHERE previous_month_amount IS NOT NULL AND year_trans = 2014 AND month_trans = 1
ORDER BY month_growth_percentage DESC
	

-- QUESTION NO 8 : During weekends which city has highest total spend to total no of transactions ratio 

SELECT 
	TOP 1 city,
	SUM(amount)/COUNT(*) AS transaction_ratio 
FROM 
	credit_card_info
WHERE DATEPART(WEEKDAY, transaction_date) IN (1,7)
GROUP BY city
ORDER BY transaction_ratio DESC;

-- QUESTION NO 9 : Which city took least number of days to reach its 500th transaction after the first transaction in that city?

-- BEST QUESTION 

with cte as (
select *
,row_number() over(partition by city order by transaction_date,transaction_id) as rn
from credit_card_info)
select top 1 city,datediff(day,min(transaction_date),max(transaction_date)) as datediff1
from cte
where rn=1 or rn=500
group by city
having count(1)=2
order by datediff1 





	



