----------SOME EXAMPLES OF WHERE QUERY-------------

select * from sales

-- Example 1: Get sales where sales > 500
select * from sales where sales > 500;

-- Example 2: Get sales for a specific customer
select * from sales where id = 123;

-- Example 3: Get sales from a specific date
select * from sales where ship_date = '2017-11-02';

-- Example 4: Get sales with cust_id
select * from sales where cust_id like  '%215';

-- Example 5: Get sales on second class ship mode
select * from sales where ship_mode = 'Second Class';

-- Example 6: Get sales on product id and discount
select * from sales where product_id like '%410' and discount > 0.5;

-- Example 7: Get sales when 2 option applied
select * from sales where ship_mode = 'first Class' or qty = 2;

-- Example 8: Get ship date data  between 2015 to 2017 
select * from sales where not ship_date between '2015-1-1' and '2017-10-10';

-- Example 9: Get sales date where id is <100 and data will be descending order
select * from sales where id <100 order by qty  desc;

-- Example 10: Get sales date where profit greater than equals to 100
select * from sales where profit >=100;

-- Example 11: Get qty data when specific id is given
select qty from sales where id in (1,2,3,4,5);

-- Example 12: Get column data using id
select id,product_id,sales from sales where id =107

-- Example 13: Get sales data using  limit
select * from sales where sales >= 5 order by id desc limit 9

