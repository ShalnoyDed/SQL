-- Создание представлений

CREATE VIEW products_suppliers_categories AS
SELECT product_name, quantity_per_unit, unit_price, units_in_stock,
company_name, contact_name, phone,
category_name, description
FROM products
JOIN suppliers USING (supplier_id)
JOIN categories USING (category_id);

SELECT *
FROM products_suppliers_categories;

SELECT *
FROM products_suppliers_categories
WHERE unit_price > 20;

DROP VIEW products_suppliers_categories;

DROP VIEW IF EXISTS products_suppliers_categories;
 
-- Обновляемые представления

SELECT * FROM orders;

CREATE OR REPLACE VIEW heavy_orders AS
SELECT * 
FROM orders
WHERE freight > 50;

SELECT * 
FROM heavy_orders
ORDER BY freight;

CREATE OR REPLACE VIEW heavy_orders AS
SELECT * 
FROM orders
WHERE freight > 100;

CREATE OR REPLACE VIEW products_suppliers_categories AS
SELECT product_name, quantity_per_unit, unit_price, units_in_stock, discontinued,
company_name, contact_name, phone, country,
category_name, description
FROM products
JOIN suppliers USING (supplier_id)
JOIN categories USING (category_id);

-----
SELECT MAX(order_id)
FROM orders;

INSERT INTO heavy_orders
VALUES (11078, 'VINET', 5, '2019-12-10', '2019-12-15', '2019-12-14', 1, 120, 
		'Hanari Carnes', 'Rua do Paco', 'Bern', NULL, 3012, 'Switzerland');
		
SELECT * 
FROM heavy_orders
ORDER BY order_id DESC;

-- показать что мы не можем удалить то чего нет в самой вьюхе
SELECT MIN(freight)
FROM orders;

DELETE FROM heavy_orders WHERE freight < 0.05;

-- а теперь удаляем то что есть во вьюхе
SELECT MIN(freight)
FROM heavy_orders;

DELETE FROM heavy_orders WHERE freight < 100.25;

DELETE FROM order_details
WHERE order_id = 10854;

-- Опция CHECK

CREATE OR REPLACE VIEW heavy_orders AS
SELECT * 
FROM orders
WHERE freight > 100;

SELECT *
FROM heavy_orders
ORDER BY freight;

INSERT INTO heavy_orders
VALUES(11900, 'FOLIG', 1, '2000-01-01', '2000-01-05', '2000-01-04', 1, 80, 'Folies gourmandes', '184, chaussee de Tournai',
	   'Lille', NULL, 59000, 'FRANCE');
	   
SELECT *
FROM heavy_orders
WHERE order_id = 11900;

CREATE OR REPLACE VIEW heavy_orders AS
SELECT * 
FROM orders
WHERE freight > 100
WITH LOCAL CHECK OPTION;

CREATE OR REPLACE VIEW heavy_orders AS
SELECT * 
FROM orders
WHERE freight > 100
WITH CASCADE CHECK OPTION;

-- ДЗ-Views-Решение
/*
1. Создать представление, которое выводит следующие колонки:
order_date, required_date, shipped_date, ship_postal_code, company_name, contact_name, phone, last_name, first_name, title из таблиц orders, customers 
и employees.
Сделать select к созданному представлению, выведя все записи, где order_date больше 1го января 1997 года.
2. Создать представление, которое выводит следующие колонки:
order_date, required_date, shipped_date, ship_postal_code, ship_country, company_name, contact_name, phone, last_name, first_name, title из таблиц orders, 
customers, employees.
Попробовать добавить к представлению (после его создания) колонки ship_country, postal_code и reports_to. Убедиться, что проихсодит ошибка. 
Переименовать представление и создать новое уже с дополнительными колонками.
Сделать к нему запрос, выбрав все записи, отсортировав их по ship_county.
Удалить переименованное представление.
3.  Создать представление "активных" (discontinued = 0) продуктов, содержащее все колонки. Представление должно быть защищено от вставки записей, 
в которых discontinued = 1.
Попробовать сделать вставку записи с полем discontinued = 1 - убедиться, что не проходит.
*/

CREATE VIEW orders_customers_employees AS
SELECT order_date, required_date, shipped_date, ship_postal_code,
company_name, contact_name, phone,
last_name, first_name, title
FROM orders
JOIN customers USING (customer_id)
JOIN employees USING (employee_id);

SELECT *
FROM orders_customers_employees
WHERE order_date > '1997-01-01';

--

CREATE OR REPLACE VIEW orders_customers_employees AS
SELECT order_date, required_date, shipped_date, ship_postal_code, ship_country, --add ship_country
company_name, contact_name, phone, postal_code, --add postal_code
last_name, first_name, title, reports_to --add reports_to
FROM orders
JOIN customers USING (customer_id)
JOIN employees USING (employee_id);

SELECT *
FROM orders_customers_employees
ORDER BY ship_country;

--
ALTER VIEW products_suppliers_categories RENAME TO products_detailed;

--
DROP VIEW IF EXISTS orders_customers_employees;

select * from products;

drop view active_products;
create or replace view active_products
as
select product_id, product_name, supplier_id, category_id, quantity_per_unit, unit_price,
units_in_stock, units_on_order, reorder_level, discontinued
FROM products
where discontinued <> 1
with local check option;

insert into active_products
values(78, 'abc', 1, 1, 'abc', 1, 1, 1, 1, 1);

--
SELECT product_name, unit_price,
CASE WHEN unit_price>95 THEN 'expensive'
     WHEN unit_price>= 50 and unit_price < 95 THEN 'middle range'
	 WHEN unit_price < 50 THEN 'cheap'
END AS expensiveness
FROM products
ORDER BY unit_price DESC;

--
select company_name, coalesce(region, 'unknown region') 
from suppliers;


