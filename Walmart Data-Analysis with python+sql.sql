show databases;
use practice2
Select * from practice2;

select count(*) from practice2;

Select payment_method , count(*) from practice2
group by payment_method;

select count(distinct branch) from practice2;

select max(quantity) from practice2;
Select min(quantity) from practice2;

#Business Problems
# Q1 Find different payment method and number of transactions,number of qty sold
select payment_method,count(*) as no_payments,
sum(quantity)as qty_sold from practice2
group by payment_method;

#Q2) Identify the highest-rated category in each branch,displaying the branch,category
select branch,category,avg(rating) as avg_rating,
Rank() over(Partition by branch order by AVG(rating) desc) as r
from practice2
group by 1,2;

# Identify the busiest day for each branch on the number of transactions
select * from (
	Select branch,TO_CHAR(To_DATE(date,'DD/MM/YY'),'Day') as day_name
	count(*) as no_transactions
	Rank() over(partition by branch,order count(*) desc) as rank
	from practice2
	group by branch;
)
where rank=1;

# calculate the total quantity of items sold per payment method 
select payment_method,
sum(quantity) as no_qty_sold from Practice2
group by payment_method ;

# determine the average, minimum, and maximum rating of products from list the city , average_rating,min_rating , and max_rating .
# list out the city,average_rating,min_rating and max_rating
Select city ,category,avg(rating) as average_rating,Min(rating),
Max(rating) from Practice2
group by city,category;

# Q6) Calculate the total profit for each category by considering total_profit,(unit_price* quantity * profit_margin).alter
#list category and total_profit,orderes from highest to lowest profit .
select category,
sum(total) as total_revenue,
sum(total* profit_margin) from Practice2
group by category;

#Determine the most common payment method for each branch
# display Branch and the preferred_payment_method 

select branch, 
payment_method,
count(*) as total_trans,
rank() over(partition by branch order by count(*) Desc) as rak
from practice2
group by branch,payment_method;

# Category sales into 3group morning,afternoon,evening
# find out each of the shift and number of invoices
select *, 
CASE WHEN Extract(Hour from (time::time))<12 then 'Morning'
when between Extract(Hour from(time::time)) Between 12 and 17 then 'Afternoon'
else 'evening'
end day_time,
count(*)
from practice2;

