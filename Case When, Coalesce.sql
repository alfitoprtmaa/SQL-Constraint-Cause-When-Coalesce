--Your turn!
--A list of product names, unit price, and label corresponding to inexpensive if unit price is 
--below $10, mid-range if price $10 up to $50 and expensive if over $50!
select * from products p;

select 
	p.productname,
	p.unitprice,
	case
		when p.unitprice < 10 then 'inexpensive'
		when p.unitprice between 10 and 50 then 'mid-range'
		when p.unitprice > 50 then 'expensive'
	end
from products p;

--Your Turn!
--Pull back orders with orderid, customerid, and year1 if orderdate is in 1996, year 2 if orderdate is in 1997, and year3 if orderdate is in 1998 
--You will have to use date_part(‘year’, orderdate) to select the year out of orderdate field
select 
	o.orderid,
	customerid,
	case
		when date_part('year', o.orderdate) = 1996 then 'year1'
		when date_part('year', o.orderdate) = 1997 then 'year2'
		when date_part('year', o.orderdate) = 1998 then 'year3'
		else 'unknown'
	end as order_year
from orders o;

--Your Turn!
--Return a list of supplier’s company name and home page. If home page is missing, put in “Call to Find” for field.
select s.companyname, coalesce(s.homepage, 'Call to Find') from suppliers s;

--Your Turn!
--Need a confirmation list of customers. Return fax number if available or phone as secondary option.
select c.customerid, coalesce(nullif(fax, ''), c.phone) from customers c;
	