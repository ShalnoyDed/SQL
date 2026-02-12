-- first func

select *
into tmp_customers
from customers

from tmp_customers

select *
from tmp_customers
--
update tmp_customers
set region = 'unknown'
where region is null
--what if this code is going to be called from the client's side?

create or replace function fix_customer_region() returns void AS $$
	update tmp_customers
    set region = 'unknown'
    where region is null
$$ language sql

--show functions section in pgAdmin
--then demonstrate
select fix_customer_region()

--hw

select * 
into tmp_order
from orders

create or replace function fix_orders_ship_region() returns void AS $$
	update tmp_order
    set ship_region = 'unknown'
    where ship_region is null
$$ language sql

select fix_orders_ship_region()

-- scalar_func

create or replace function get_total_number_of_goods() returns bigint AS $$
	select sum(units_in_stock)
	from products
$$ language sql;

create or replace function get_total_number_of_goods() returns real AS $$
	select avg(unit_price)
	from products
$$ language sql;



select get_total_number_of_goods() as total_goods --as в самой функции будет проигнорирован

--hw
create or replace function get_max_price_from_discontinued() returns real AS $$
	select max(unit_price)
	from products
	where discontinued = 1
$$ language sql;

select get_max_price_from_discontinued()

--Unless the function is declared to return void, 
--the last statement must be a SELECT, or an INSERT, UPDATE, or DELETE that has a RETURNING clause.

--*DO*--
--DO executes an anonymous code block, or in other words a transient anonymous function in a procedural language.
--The code block is treated as though it were the body of a function with no parameters, returning void. It is parsed and executed a single time.
DO $$
BEGIN
   select sum(units_in_stock)
   from products
END$$;

-- with args

create or replace function get_product_price_by_name(prod_name varchar) returns real as $$
	select unit_price
	from products
	where product_name = prod_name
$$ language sql;

select get_product_price_by_name('Chocolade')

select *
from products;

--тут на самом деле нет гарантии что название уникально и может вернуться таблица 
--а не одно значение в теории

--hw
drop function get_order_quantity;
create or replace function get_order_quantity(ship_country varchar) returns smallint as $$
	select MAX(quantity)
	from orders
	join order_details using(order_id)
	--where ship_country = $1
	where ship_country = get_order_quantity.ship_country
$$ language sql;

select get_order_quantity('France');

select *
from orders
join order_details using(order_id)
where ship_country = 'France'
order by quantity desc
join order_details using(order_id)

-- in-out

drop function if exists get_price_boundaries;
create or replace function get_price_boundaries(out max_price real, out min_price real) AS $$
	SELECT MAX(unit_price), MIN(unit_price)
	FROM products
$$ language sql;

select get_price_boundaries()

--

drop function if exists get_price_boundaries_by_discontinuity;
create or replace function get_price_boundaries_by_discontinuity(in is_discontinued int, out max_price real, out min_price real) AS $$
	SELECT MAX(unit_price), MIN(unit_price)
	FROM products
	where discontinued = is_discontinued
$$ language sql;

select get_price_boundaries_by_discontinuity(1)

--HW
drop function if exists get_freight_boundaries_by_shipped_dates;
create or replace function get_freight_boundaries_by_shipped_dates(
		start_date date, end_date date, out max_price real, out min_price real
	) AS $$
	
	SELECT MAX(freight), MIN(freight)
	FROM orders
	where shipped_date BETWEEN start_date and end_date
	
$$ language sql;

select get_freight_boundaries_by_shipped_dates('1997-06-01', '1997-06-12')

select *
from orders

-- default vals

drop function if exists get_price_boundaries_by_discontinuity;
create or replace function get_price_boundaries_by_discontinuity
	 (in is_discontinued int DEFAULT 1, out max_price real, out min_price real) AS $$
	SELECT MAX(unit_price), MIN(unit_price)
	FROM products
	where discontinued = is_discontinued
$$ language sql;

select get_price_boundaries_by_discontinuity(1);
select get_price_boundaries_by_discontinuity(); --with default

--hw
drop function if exists get_freight_boundaries_by_shipped_dates;
create or replace function get_freight_boundaries_by_shipped_dates(
		start_date date DEFAULT '1997-06-01', end_date date DEFAULT '1997-06-12', out max_price real, out min_price real
	) AS $$
	
	SELECT MAX(freight), MIN(freight)
	FROM orders
	where shipped_date BETWEEN start_date and end_date
	
$$ language sql;

select get_freight_boundaries_by_shipped_dates('1997-06-01', '1997-06-12');
select get_freight_boundaries_by_shipped_dates();

-- set_of

--Отдельный крупный вопрос касается возврата множественных строк

--*How to return a set of primitive type values*--
drop function if exists get_average_prices_by_product_categories;
create or replace function get_average_prices_by_product_categories() 
		returns setof double precision as $$
	
	select AVG(unit_price)
	from products
	group by category_id	
	
$$ language sql;

select * from get_average_prices_by_product_categories()
--to name the resulting column use 'as'
select * from get_average_prices_by_product_categories() as average_prices

--*How to return a set of columns*--
--*With OUT parameters*--
drop function if exists get_average_prices_by_product_categories;
create or replace function get_average_prices_by_product_categories(out sum_price real, out avg_price float8) 
		returns setof record as $$
	
	select SUM(unit_price), AVG(unit_price)
	from products
	group by category_id;
				
$$ language sql;

select sum_price from get_average_prices_by_product_categories();
select sum_price, avg_price from get_average_prices_by_product_categories();

--won't work
select sum_of, in_avg from get_average_prices_by_product_categories();

--will work
select sum_price as sum_of, avg_price as in_avg 
from get_average_prices_by_product_categories();

--*How to return a set of columns*--
--*WithOUT OUT parameters*--
drop function if exists get_average_prices_by_product_categories;
create or replace function get_average_prices_by_product_categories() 
		returns setof record as $$
	
	select SUM(unit_price), AVG(unit_price)
	from products
	group by category_id;
				
$$ language sql;

--won't work in all 4 syntax options
select sum_price from get_average_prices_by_product_categories();
select sum_price, avg_price from get_average_prices_by_product_categories();
select sum_of, in_avg from get_average_prices_by_product_categories();
select * from get_average_prices_by_product_categories();

--works only this
select * from get_average_prices_by_product_categories() as (sum_price real, avg_price float8);

--returns table
drop function if exists get_customers_by_country;
create or replace function get_customers_by_country(customer_country varchar) 
		returns table(char_code char, company_name varchar) as $$
	
	select customer_id, company_name
	from customers	
	where country = customer_country
	
$$ language sql;

--правила селекта все те же что и при returns setof
select * from get_customers_by_country('USA');
select company_name from get_customers_by_country('USA');
select char_code, company_name from get_customers_by_country('USA');

--setof table
drop function if exists get_customers_by_country;
create or replace function get_customers_by_country(customer_country varchar) 
		returns setof customers as $$
	
	-- won't work: select company_name, contact_name
	select * -- !!!!!!!!
	from customers	
	where country = customer_country
	
$$ language sql;

select * from get_customers_by_country('USA');
-- получим просто простыню текста: select get_customers_by_country('USA');

select contact_name, city
from get_customers_by_country('USA');


--hw
drop function if exists sold_more_than;
create or replace function sold_more_than(min_sold_boundary int) 
		returns setof products as $$
	
	select * from products
	where product_id IN (
		select product_id from
		(select sum(quantity), product_id
		 from order_details
		 group by product_id
		 having sum(quantity) >min_sold_boundary
		) as filtered_out
	)
	
$$ language sql;

select sold_more_than(100)

-- plpgSQL

--*RETURN in plpgsql*--
CREATE OR REPLACE FUNCTION get_total_number_of_goods() RETURNS bigint AS $$
BEGIN
	RETURN sum(units_in_stock)
	FROM products;
END;
$$ LANGUAGE plpgsql;

SELECT get_total_number_of_goods();

CREATE OR REPLACE FUNCTION get_max_price_from_discontinued() RETURNS real AS $$
BEGIN
	RETURN max(unit_price)
	FROM products
	WHERE discontinued = 1;
END;
$$ LANGUAGE plpgsql;

SELECT get_max_price_from_discontinued();

CREATE OR REPLACE FUNCTION get_price_boundaries(OUT max_price real, OUT min_price real) AS $$
BEGIN
	--max_price := MAX(unit_price) FROM products;
	--min_price := MIN(unit_price) FROM products;
	SELECT MAX(unit_price), MIN(unit_price)
	INTO max_price, min_price -- !!!!!!!!!
	FROM products;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM get_price_boundaries();

CREATE OR REPLACE FUNCTION get_sum(x int, y int, out result int) AS $$
BEGIN
	result = x + y;
	RETURN;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM get_sum(2, 3);

DROP FUNCTION IF EXISTS get_customers_by_country;
CREATE FUNCTION get_customers_by_country(customer_country varchar) RETURNS SETOF customers AS $$
BEGIN
	RETURN QUERY -- множественные записи
	SELECT *
	FROM customers
	WHERE country = customer_country;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM get_customers_by_country('USA');



--* Declaring variables*--:
drop function if exists get_square;
create or replace function get_square(ab real, bc real, ac real) returns real AS $$
declare
	perimeter real;
begin
	perimeter:=(ab+bc+ac)/2;
	return sqrt(perimeter * (perimeter - ab) * (perimeter - bc) * (perimeter - ac));
end;
$$ language plpgsql;

select get_square(6, 6, 6)

--*Final example here*--
CREATE OR REPLACE FUNCTION middle_priced()
RETURNS SETOF products AS $$

	DECLARE
		average_price real;
		bottom_price real;
		top_price real;
	BEGIN
		SELECT AVG(unit_price) INTO average_price
		FROM products;

		bottom_price := average_price * .75;
		top_price := average_price * 1.25;

		RETURN QUERY SELECT * FROM products
		WHERE unit_price between bottom_price AND top_price;
	END;
$$ LANGUAGE plpgsql;

-- logic

--*IF-THEN-ELSE*--
drop function if exists convert_temp_to;
create or replace function convert_temp_to(temperature real, to_celsius bool DEFAULT true) returns real AS $$
declare
	result_temp real;
begin
	if to_celsius then
		result_temp = (5.0/9.0)*(temperature-32);
	else
		result_temp:=(9*temperature+(32*5))/5.0;
	end if;
	
	return result_temp;
end;
$$ language plpgsql;

select convert_temp_to(80);
select convert_temp_to(26.7, false);

--*IF-ELSIF-ELSE*--

drop function if exists get_season;
create or replace function get_season(month_number int) returns text AS $$
declare
	season text;
begin
	if month_number BETWEEN 3 and 5 then
		season = 'Spring';
	elsif month_number BETWEEN 6 and 8 then
		season = 'Summer';
	elsif month_number BETWEEN 9 and 11 then
		season = 'Autumn';
	else
		season = 'Winter';
	end if;
	
	return season;

end;
$$ language plpgsql;

select get_season(12)

-- looping

CREATE OR REPLACE FUNCTION fibonacci (n INTEGER) 
   RETURNS INTEGER AS $$ 
DECLARE
   counter INTEGER := 0 ; 
   i INTEGER := 0 ; 
   j INTEGER := 1 ;
BEGIN
   IF (n < 1) THEN
      RETURN 0 ;
   END IF; 
   
   WHILE counter <= n 
   LOOP
      counter := counter + 1 ; 
      SELECT j, i + j INTO i, j;
   END LOOP ; 
   
   RETURN i ;
END ;
-- rewritten with explicit exit instead if WHILE--
CREATE OR REPLACE FUNCTION fibonacci (n INTEGER) 
   RETURNS INTEGER AS $$ 
DECLARE
   counter INTEGER := 0 ; 
   i INTEGER := 0 ; 
   j INTEGER := 1 ;
BEGIN
 
   IF (n < 1) THEN
      RETURN 0 ;
   END IF; 
   
   LOOP 
      EXIT WHEN counter = n ; 
      counter := counter + 1 ; 
      SELECT j, i + j INTO i,   j ;
   END LOOP ; 
   
   RETURN i ;
END ; 
$$ LANGUAGE plpgsql;

--*RETURN NEXT*--
-- Иногда нам необходима построчная обработка данных и уже затем построчный их возврат из функции
-- в таком случае надо использовать выражение RETURN NEXT для возврата каждой строки. 
-- Это выражение можно вызывать несколько раз и результатом каждого вызова будет новая строка в выходном наборе данных.
-- Вот простейший пример:
CREATE OR REPLACE FUNCTION return_setof_int() RETURNS SETOF int AS
$$
BEGIN
  RETURN NEXT 1;
  RETURN NEXT 2;
  RETURN NEXT 3;
  RETURN; -- Необязательный
END
$$ LANGUAGE plpgsql;

--RETURN NEXT:
CREATE OR REPLACE FUNCTION test0()
 RETURNS TABLE(y integer, result text) AS $$
BEGIN
    FOR y, result IN 
        SELECT s.y, 'hi' result FROM generate_series(1,10,1) AS s(y)
    LOOP
        RETURN NEXT y;
    END LOOP;
END
$$ LANGUAGE plpgsql;

SELECT * FROM test0();

--а вот пример посложнее--
CREATE OR REPLACE FUNCTION after_christmas_sale() RETURNS SETOF products AS $$
DECLARE
	product record;
BEGIN
	FOR product IN
		SELECT * FROM products
	LOOP
		IF product.category_id IN (1,4,8) THEN
			product.unit_price = product.unit_price * .80;
		ELSIF product.category_id IN (2,3,7) THEN
			product.unit_price = product.unit_price * .75;
		ELSE
			product.unit_price = product.unit_price * 1.10;
		END IF;
		RETURN NEXT product;
	END LOOP;

	RETURN;

END;
$$ LANGUAGE plpgsql;

SELECT * FROM after_christmas_sale();

-- Raise Error

--Raise Error
drop function if exists get_season;
create or replace function get_season(month_number int) returns text AS $$
declare
	season text;
begin
	if month_number BETWEEN 3 and 5 then
		season = 'Spring';
	elsif month_number BETWEEN 6 and 8 then
		season = 'Summer';
	elsif month_number BETWEEN 9 and 11 then
		season = 'Autumn';
	else
		season = 'Winter';
	end if;
	
	return season;

end;
$$ language plpgsql;

select get_season(15) --raise error how to?, array of months and for loop over it?

-- HW-functions

-- good example of a function

CREATE OR REPLACE FUNCTION random_between(low INT ,high INT) 
   RETURNS INT AS
$$
BEGIN
   RETURN floor(random()* (high-low + 1) + low);
END;
$$ language 'plpgsql' STRICT;

-- std_funcs


--string functions--
select chr(72);

select concat('Abra', '-abra-', 'cadabra');

select upper('abcd'); -- удобно для сравнения
select lower('ABCD');

select initcap('hello, John');

--substring-related funcs
select position('lo' in 'hello'); --starting at 4
select overlay('h___o' placing 'ell' from 2 for 3); -- where from and how many chars

select substring('abra_cadabra_abra' from 6 for 7) -- by index & number of chars
--select using regex (by posix and sql)

select trim(both ' ' from ' Hello ');
select trim(leading ' ' from ' Hello ');
select trim(trailing ' ' from ' Hello ');

--select convert('text_in_ascii', 'ascii', 'UTF8')

--replace

--numerical functions--
select abs(-1), abs(1);

--what about rounding mode?
select round(3.4),round(3.6),round(3.6);
select ceil(3.4),ceil(3.5),ceil(3.6),ceil(4);
select floor(3.4),floor(3.5),floor(3.6), floor(4);

select sign(-1), sign(1);

select mod(5, 2), mod(4, 2);
select mod(5,2)=0; --if it is even?

select sqrt(16), sqrt(4.5);
select format(sqrt(4.5), 2);
select power(2, 5) --or pow in short

select greatest(1,2,3,4,5);

--DATES & TIMES--
select current_date;

select 
	extract(day from date '2020-02-20') as day, 
	extract(month from date '2020-01-15') as month, 
	extract(year from date '2020-01-15') as year
	
select date_trunc('month', date'2020-01-15') -- cut off days
select date_trunc('year', date'2020-01-15') -- cut off months & days

select current_date + integer '3';
select current_date + interval '2 hours 30 minutes';
select current_date + interval '1 day';

select localtimestamp + interval '2 hours 30 minutes';
select localtimestamp + time '02:30';

--conversion--

--todo: casting example

select convert(int, 2.5);