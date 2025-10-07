----9 JOIN QUERY WITH SUBQUERY----
select * from sales
select * from customer
select * from product
select * from ecom_data
--EXAMPLE 1 --

select * from sales as s
inner join customer as c
on s.cust_id = c.cust_id
where age < 60
order by postal_code desc

--SUBQUERY--
select * from ( select * from sales as s inner join customer as c on s.cust_id = c.cust_id) as sc where age < 60 order by postal_code desc

--EXAMPLE 2 --

select * from sales as s
full join   product as p
on s.product_id = p.product_id
where s.product_id like '%240' and profit >50

--SUBQUERY--
select * from sales as s where s.product_id in ( select product_id from product where profit > 50)and s.product_id like '%240'

--EXAMPLE 3 --
select * from sales as s
left join customer as c
on s.cust_id = c.cust_id
where order_date between '2014-01-01' and '2016-11-11' and age > '60'

--SUBQUERY--
select * from sales as s where s.cust_id in ( select cust_id from customer where age > 60) and s.order_date between '2014-01-01' and '2016-11-11'

--EXAMPLE 4 --
select profit from sales as s
join customer as c
on s.cust_id = c.cust_id
group by profit
having profit <10

--SUBQUERY--
select s.profit from sales as s where s.profit <10 and s.cust_id in (select cust_id from customer)group by s.profit

--EXAMPLE 5 --
select age from sales as s
full join customer as c
on s.cust_id = c.cust_id
where ship_mode like 'Stand%'
group by age
having age < 50

--SUBQUERY--

select age from ( select c.age from sales as s full join customer as c on s.cust_id = c.cust_id where s.ship_mode like 'Stand%')
as filtered_data group by age having age < 50

--EXAMPLE 6 --

select * from sales as s
inner join customer as c
on s.cust_id = c.cust_id
where state = 'Illinois'
order by id;

--SUBQUERY--

select * from sales 
where cust_id in (select cust_id from customer where state = 'Illinois')

--EXAMPLE 7 --
select category, sum(sales) from sales as s
inner join product as p
on s.product_id = p.product_id
group by category
order by sum(sales) asc

--SUBQUERY--
select category, sum(sales) from sales join (select product_id, category from product) as p
on sales.product_id = p.product_id group by category order by sum(sales) asc

--EXAMPLE 8 --
select avg(profit) from sales as s
inner join customer as c
on s.cust_id = c.cust_id
group by state
order by avg(profit) desc

--SUBQUERY--
select avg(profit) from sales join (select cust_id, state from customer) as con sales.cust_id = c.cust_id
group by state order by avg(profit) desc

--EXAMPLE 9--
select avg(s.qty) , p.category from sales as s
inner join product as p
on s.product_id = p.product_id
group by p.category
having avg(s.qty) > 2

--SUBQUERY--

select avg(qty),(select category from product as p where p.product_id = s.product_id)
from sales as s group by category  having avg(qty) > 2
