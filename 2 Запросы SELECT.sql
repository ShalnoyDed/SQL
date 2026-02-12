-- Полная выборка
SELECT *
FROM products;

SELECT product_id, product_name, unit_price
FROM products;

-- Выборка и элементарная арифметика
SELECT product_id, product_name, unit_price * units_in_stock
FROM products;

-- DISTINCT
SELECT title
FROM employees;

SELECT DISTINCT title
FROM employees;

SELECT DISTINCT country, title
FROM employees;

-- COUNT
SELECT COUNT(*)
FROM employees;

SELECT COUNT(DISTINCT country)
FROM employees;

-- ДЗ-простые выборки
/*
1. Выведите все столбцы и строки из таблицы customers.

2. Выбрать все записи из таблицы customers, но только колонки "имя контакта" (contact_name) и "город" (city).

3. Выбрать все записи из таблицы orders, но взять две колонки: идентификатор заказа (order_id) и колонку, 
значение в которой мы рассчитываем как разницу между датой отгрузки (shipped_date) и датой формирования заказа (order_date).

4. Выбрать все уникальные города (city) в которых "зарегестрированы" заказчики (customers).

5. Выбрать все уникальные сочетания городов (city) и стран (country) в которых "зарегистрированы" заказчики (customers).

6. Посчитать кол-во заказчиков (customers)

7. Посчитать кол-во уникальных стран (country) в которых "зарегестрированы" заказчики (customers).
*/

SELECT *
FROM customers;

SELECT contact_name, city
FROM customers;

SELECT order_id, shipped_date - order_date
FROM orders;

SELECT DISTINCT city
FROM customers;

SELECT DISTINCT city, country
FROM customers;

SELECT COUNT(*)
FROM customers;

SELECT COUNT(DISTINCT country)
FROM customers

-- WHERE
SELECT company_name, contact_name, phone, country
FROM customers
WHERE country = 'USA';

SELECT *
FROM products
WHERE unit_price > 20;

SELECT COUNT(*)
FROM products
WHERE unit_price < 20;

SELECT *
FROM products
WHERE discontinued = 1;

SELECT *
FROM customers
WHERE city <> 'Berlin';

SELECT *
FROM orders
WHERE order_date >= '1998-03-01';

-- AND, OR

SELECT *
FROM products
WHERE unit_price > 25 AND units_in_stock > 40;

SELECT *
FROM customers
WHERE city = 'Berlin' OR city = 'London' OR city = 'San Francisco';

SELECT *
FROM orders
WHERE shipped_date > '1998-04-30' AND (freight < 75 OR freight > 150);

-- BETWEEN
SELECT *
FROM orders
WHERE freight >= 20 AND freight <= 40;

-- the same with BETWEEN including boundaries
SELECT COUNT(*)
FROM orders
WHERE freight BETWEEN 20 AND 40;

SELECT COUNT(*)
FROM orders
WHERE freight >= 20 AND freight < 40;

SELECT *
FROM orders
WHERE order_date BETWEEN '1998-03-30' AND '1998-04-03'

SELECT *
FROM orders
WHERE order_date > '1998-03-30' AND order_date < '1998-04-03'

-- IN NOT IN
SELECT *
FROM customers
WHERE country = 'Mexico' OR country = 'Germany' OR country = 'USA' OR country = 'Canada';

SELECT *
FROM customers
WHERE country IN ('Mexico', 'Germany', 'USA', 'Canada');

SELECT *
FROM products
WHERE category_id IN (1, 3, 5, 7)

SELECT *
FROM customers
WHERE country NOT IN ('Mexico', 'Germany', 'USA', 'Canada');

SELECT *
FROM products
WHERE category_id NOT IN (1, 3, 5, 7)

-- ORDER BY
SELECT DISTINCT country
FROM customers;

SELECT DISTINCT country
FROM customers
ORDER BY country;

SELECT DISTINCT country
FROM customers
ORDER BY country ASC;

-- if we want to make it descending, then:
SELECT DISTINCT country
FROM customers
ORDER BY country DESC;

-- we also can ordery by more than one column:
SELECT DISTINCT country, city
FROM customers
ORDER BY country DESC, city DESC;

--nothing stops us from using ASC and DESC as we want (combining them):
SELECT DISTINCT country, city
FROM customers
ORDER BY country DESC, city ASC;

-- MIN MAX

SELECT ship_city, order_date
FROM orders
WHERE ship_city = 'London'
ORDER BY order_date

SELECT MIN(order_date)
FROM orders
WHERE ship_city = 'London'

--

SELECT ship_city, order_date
FROM orders
WHERE ship_city = 'London'
ORDER BY order_date DESC;

SELECT MAX(order_date)
FROM orders
WHERE ship_city = 'London'

SELECT AVG(unit_price)
FROM products
WHERE discontinued <> 1

SELECT SUM(units_in_stock)
FROM products
WHERE discontinued <> 1

/*
1. Выбрать все заказы (orders) из стран (ship_country) France, Austria, Spain.
2. Выбрать все заказы (orders), отсортировать по required_date (по убыванию) и отсортировать по дате отгрузке (shipped_date, по возрастанию).
3. Выбрать минимальную цену (unit_price) среди тех продуктов (products), которых в продаже (units_in_stock) более 30 единиц.
4. Выбрать максимальное кол-во единиц товара  (units_in_stock) среди тех продуктов (products), которые стоят (unit_price) более 30.
5. Найти среднее значение дней уходящих на доставку с даты формирования (order_date) заказа (orders) в USA (ship_country).
6. Найти сумму (кол-во * цену), на которую имеется товаров причём таких, которые не были сняты с продаж (см. на поле discontinued).
*/

SELECT *
FROM orders
WHERE ship_country IN ('France', 'Austria', 'Spain');

SELECT *
FROM orders
ORDER BY required_date DESC, shipped_date

SELECT MIN(unit_price)
FROM products
WHERE units_in_stock > 30

SELECT MAX(units_in_stock)
FROM products
WHERE unit_price > 30

SELECT AVG(shipped_date - order_date)
FROM orders
WHERE ship_country = 'USA'

SELECT SUM(unit_price * units_in_stock)
FROM products
WHERE discontinued <> 1

-- LIKE

SELECT last_name, first_name
FROM employees
WHERE first_name LIKE '%n'

SELECT last_name, first_name
FROM employees
WHERE last_name LIKE 'B%'

SELECT last_name, first_name
FROM employees
WHERE last_name LIKE 'Buch%'

SELECT last_name, first_name
FROM employees
WHERE last_name LIKE '_uch%'

-- LIMIT

SELECT product_name, unit_price
FROM products
WHERE discontinued <> 1
ORDER BY unit_price DESC
LIMIT 10

-- IS NOT NULL

SELECT *
FROM orders;

SELECT ship_city, ship_region, ship_country
FROM orders
WHERE ship_region IS NULL;

SELECT ship_city, ship_region, ship_country
FROM orders
WHERE ship_region IS NOT NULL;

-- GROUP BY

SELECT ship_country, COUNT(*)
FROM orders
WHERE freight > 50
GROUP BY ship_country
ORDER BY COUNT(*) DESC;

SELECT category_id, SUM(UnitsInStock)
FROM products
GROUP BY category_id
ORDER BY SUM(units_in_stock) DESC;
LIMIT 5

-- HAVING

SELECT category_id, SUM(unit_price * units_in_stock)
FROM products
WHERE discontinued <> 1
GROUP BY category_id
HAVING SUM(unit_price * units_in_stock) > 5000
ORDER BY SUM(unit_price * units_in_stock) DESC;

-- UNION EXCEPT INTERSECT ALL

-- UNION & UNION ALL - same number of columns in both queries
SELECT country
FROM customers
UNION
SELECT country
FROM employees

SELECT country
FROM customers
UNION ALL
SELECT country
FROM employees

-- distinct would not help, if want disctinct - use UNION
SELECT DISTINCT country
FROM customers
UNION ALL
SELECT DISTINCT country
FROM employees

SELECT country 
FROM customers
INTERSECT
SELECT country
FROM suppliers

SELECT country 
FROM customers
EXCEPT
SELECT country
FROM suppliers

--EXCEPT returns all rows that are in the result of query1 but not in the result of query2. 
--(This is sometimes called the difference between two queries.) 
--Again, duplicates are eliminated unless EXCEPT ALL is used.
SELECT country 
FROM customers
EXCEPT ALL
SELECT country
FROM suppliers

/*
1. Выбрать все записи заказов (orders) в которых наименование страны отгрузки (ship_country) начинается с 'U'.
2. Выбрать записи заказов (orders) (включить колонки идентификатора заказа - order_id, 
идентификатора заказчика - customer_id, веса - freight и страны отгузки - ship_country), 
которые должны быть отгружены в страны (ship_country) имя которых начинается с 'N', отсортировать по весу (фрахту - freight по убыванию) 
и вывести только первые 10 записей.
3. Выбрать записи работников (включить колонки имени - first_name, фамилии - last_name, телефона - home_phone) в которых регион (region) неизвестен.
4. Подсчитать кол-во заказчиков (customers) регион (region) которых известен.
5. Подсчитать кол-во поставщиков (suppliers) в каждой из стран (country) и отсортировать результаты группировки по убыванию кол-ва. Вывести country и количество.
6. Подсчитать суммарный вес (фрахт - freight) заказов (orders) в которых известен регион доставки, сгруппировав по странам, 
затем отфильтровать по суммарному весу: вывести только те записи, где суммарный вес - фрахт (freight) больше 2750 и отсортировать 
по убыванию суммарного веса.
7. Выбрать все уникальные страны (country) заказчиков (customers) и поставщиков (suppliers) и отсортировать страны по возрастанию.
8. Выбрать такие страны (country) в которых "зарегистированы" одновременно и заказчики (customers) и поставщики (suppliers) и работники (employees).
9. Выбрать такие страны (country) в которых "зарегистированы" одновременно заказчики (customers) и поставщики (suppliers), 
но при этом в них не "зарегистрированы" работники (employees).
*/
------------------------------------------------------------------------------
SELECT *
FROM orders
WHERE ship_country LIKE 'U%';

SELECT order_id, customer_id, freight, ship_country
FROM orders
WHERE ship_country LIKE 'N%'
ORDER BY freight DESC
LIMIT 10

SELECT first_name, last_name, home_phone
FROM employees
WHERE region IS NULL

SELECT COUNT(*)
FROM customers
WHERE region IS NOT NULL

SELECT country, COUNT(*)
FROM suppliers
GROUP BY country
ORDER BY COUNT(*) DESC

SELECT ship_country, SUM(freight)
FROM orders
WHERE ship_region IS NOT NULL
GROUP BY ship_country
HAVING SUM(freight) > 2750
ORDER BY SUM(freight) DESC


SELECT country
FROM customers
UNION
SELECT country
FROM suppliers
ORDER BY country

SELECT country 
FROM customers
INTERSECT
SELECT country
FROM suppliers
INTERSECT
SELECT country
FROM employees

SELECT country 
FROM customers
INTERSECT
SELECT country
FROM suppliers
EXCEPT
SELECT country
FROM employees