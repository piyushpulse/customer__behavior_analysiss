select gender,sum(purchase_amount) from customer
group by gender;

select customer_id,purchase_amount from customer
where discount_applied='yes' 
and  purchase_amount > (select avg(purchase_amount) from customer);

select  item_purchased, round(avg(review_rating),2) from
customer
group by item_purchased
order by avg(review_rating) desc
limit 5;
select shipping_type, avg(purchase_amount)
from customer
where shipping_type='express' or shipping_type='standard'
group by shipping_type;

select  item_purchased,
round((sum(case when discount_applied='yes' then 1 else 0 end)
/count(*))*100,2) as c
from customer 
group by item_purchased
order by c desc
limit 5;

select subscription_status, avg(purchase_amount)
,sum(purchase_amount) from customer
group by subscription_status;

select * from (
select t.category, t.item_purchased,t.tot
, Row_number() over( partition by t.category  order by t.c desc) as rankno from (
select category, item_purchased ,
count(item_purchased) as c,count(customer_id) as tot
from customer 
group by category, item_purchased) as t
order by t.category) as a
where a.rankno in (1,2,3);

select subscription_status, count(customer_id) as repeated_buyer
from customer
where previous_purchases>5
group by subscription_status;

select age_group,sum(purchase_amount) as total_amount
from customer
group by age_group;