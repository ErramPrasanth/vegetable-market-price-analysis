-- Which market has the highest average modal price?

select Market,avg(Modal_Price) as avg_modal_price from cleaned_market
group by Market
order by avg_modal_price desc
limit 1;

-- Which market has the highest maximum price?

select Market,max(Max_Price) as max_price from cleaned_market
group by Market
order by max_price desc;


-- Which market has the lowest average price?
select Market,avg(Modal_Price) as avg_modal_price from cleaned_market
group by Market
order by avg_modal_price 
limit 1;

-- How many commodities are sold in each market?

select Market,count(distinct(Commodity)) as commodity_count from cleaned_market
group by Market;

-- Which market has the most records/trading activity?

select Market,count(*) as total_count from cleaned_market
group by Market
order by total_count desc
limit 1;


-- Which commodities have the highest average price?

select Commodity,avg(Modal_Price) as avg_price from cleaned_market
group by Commodity
order by avg_price desc
limit 1;

-- Which commodities have the lowest average price?

select Commodity,avg(Modal_Price) as avg_price from cleaned_market
group by Commodity
order by avg_price 
limit 1;

-- Which commodities appear most frequently?
select Commodity,count(*) as frequency from cleaned_market
group by Commodity
order by frequency desc
limit 1;


-- Which commodities show the largest price range (Max_Price - Min_Price)?

select Commodity,max(round(Max_Price - Min_Price)) as price_range from cleaned_market
group by Commodity
order by price_range desc
limit 1;

-- Average price by month.
select month(Arrival_Date) as month_no,avg(Modal_Price) as avg_price from cleaned_market
group by month(Arrival_Date)
order by month_no;


-- Average price by quarter.
select quarter(Arrival_Date) as quarter_m,avg(Modal_Price) as avg_price from cleaned_market
group by quarter(Arrival_Date)
order by quarter_m;

