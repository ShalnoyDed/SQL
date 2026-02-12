-- Управляем таблицами
CREATE TABLE student
(
	student_id serial,
	first_name varchar,
	last_name varchar,
	birthday date,
	phone varchar
);

CREATE TABLE cathedra
(
	cathedra_id serial,
	cathedra_name varchar,
	dean varchar
);

ALTER TABLE student
ADD COLUMN middle_name varchar;

ALTER TABLE student
ADD COLUMN rating float;

ALTER TABLE student
ADD COLUMN enrolled date;

ALTER TABLE student
DROP COLUMN middle_name;

ALTER TABLE cathedra
RENAME TO chair;

ALTER TABLE chair
RENAME cathedra_id TO chair_id;

ALTER TABLE chair
RENAME cathedra_name TO chair_name;

ALTER TABLE student
ALTER COLUMN first_name SET DATA TYPE varchar(64);

ALTER TABLE student
ALTER COLUMN last_name SET DATA TYPE varchar(64);

ALTER TABLE student
ALTER COLUMN phone SET DATA TYPE varchar(30);

CREATE TABLE faculty
(
	faculty_id serial,
	faculty_name varchar
);

INSERT INTO faculty
VALUES
('faculty1'),
('faculty2'),
('faculty3');

SELECT * FROM faculty;

TRUNCATE TABLE faculty RESTART IDENTITY;

DROP TABLE faculty;

-- ДЗ 1 по DDL-Решение
/*
1. Создать таблицу teacher с полями teacher_id serial, first_name varchar, last_name varchar, birthday date, phone varchar, title varchar
2. Добавить в таблицу после создания колонку middle_name varchar
3. Удалить колонку middle_name
4. Переименовать колонку birthday в birth_date
5. Изменить тип данных колонки phone на varchar(32)
6. Создать таблицу exam с полями exam_id serial, exam_name varchar(256), exam_date date
7. Вставить три любых записи с автогенерацией идентификатора
8. Посредством полной выборки убедиться, что данные были вставлены нормально и идентификаторы были сгенерированы с инкрементом
9. Удалить все данные из таблицы со сбросом идентификатор в исходное состояние
*/

CREATE TABLE teacher
(
	teacher_id serial,
	first_name varchar,
	last_name varchar,
	birthday date,
	phone varchar,
	title varchar
);

ALTER TABLE teacher
ADD COLUMN middle_name varchar;

ALTER TABLE teacher
DROP COLUMN middle_name;

ALTER TABLE teacher
RENAME birthday TO birth_date;

ALTER TABLE teacher
ALTER COLUMN phone SET DATA TYPE varchar(32);

CREATE TABLE exam
(
	exam_id serial,
	exam_name varchar(256),
	exam_date date
);

INSERT INTO exam (exam_name, exam_date)
VALUES ('exam 1', '2018-01-10'),
       ('exam 2', '2018-02-10'),
       ('exam 3', '2018-03-10');

SELECT * FROM exam;

TRUNCATE TABLE exam RESTART IDENTITY;

-- Primary Key

DROP TABLE chair;
CREATE TABLE chair
(
	cathedra_id serial PRIMARY KEY,
	chair_name varchar,
	dean varchar
);

INSERT INTO chair
VALUES (1, 'name', 'dean');

--no duplicates
INSERT INTO chair
VALUES (1, 'name', 'dean');

--no NULLs
INSERT INTO chair
VALUES (NULL, 'name', 'dean');

--only UNIQUE NOT NULLs
INSERT INTO chair
VALUES (2, 'name', 'dean');

--equivalent (almost) to:
DROP TABLE chair;
CREATE TABLE chair
(
	cathedra_id serial UNIQUE NOT NULL,
	chair_name varchar,
	dean varchar
);
ALTER TABLE chair
DROP CONSTRAINT chair_cathedra_id_key

select constraint_name
from information_schema.key_column_usage
where table_name = 'chair'
  and table_schema = 'public'
  and column_name = 'cathedra_id';
  
ALTER TABLE chair
ADD PRIMARY KEY(chair_id);

-- Foreign Key

CREATE TABLE public.publisher
(
    publisher_id integer NOT NULL,
    publisher_name varchar(128) NOT NULL,
    address text NOT NULL,
    
	CONSTRAINT PK_publisher_id PRIMARY KEY(publisher_id)
);

CREATE TABLE public.book
(
    book_id integer NOT NULL,
    title text NOT NULL,
    isbn character varying(32) NOT NULL,
    publisher_id integer NOT NULL,
	
	CONSTRAINT PK_book_book_id PRIMARY KEY(book_id)
);


--добавим немного данных в publisher
INSERT INTO publisher 
VALUES 
(1, 'Everyman''s Library', 'NY'),
(2, 'Oxford University Press', 'NY'),
(3, 'Grand Central Publishing', 'Washington'),
(4, 'Simon & Schuster', 'Chicago');

--без FK мы можем пихать любые значения
INSERT INTO book
VALUES 
(1, 'The Diary of a Young Girl', '0199535566', 10); -- Everyman's Library

SELECT *
FROM book;

TRUNCATE TABLE book;

ALTER TABLE book
ADD CONSTRAINT fk_books_publisher FOREIGN KEY(publisher_id) REFERENCES publisher(publisher_id);

-- теперь всякую дичь на вставить
insert into book
values 
(1, 'The Diary of a Young Girl', '0199535566', 10);

--если хотим сразу задать ограничение при создании таблицы
DROP TABLE book;

CREATE TABLE public.book
(
    book_id integer NOT NULL,
    title text NOT NULL,
    isbn character varying(32) NOT NULL,
    publisher_id integer NOT NULL,
	
	CONSTRAINT PK_book_book_id PRIMARY KEY(book_id),
	CONSTRAINT FK_book_publisher FOREIGN KEY (publisher_id) REFERENCES publisher(publisher_id)
);

--если хотим удалить ограничение
ALTER TABLE book
DROP CONSTRAINT FK_book_publisher;

-- CHECK

DROP TABLE IF EXISTS book;

CREATE TABLE public.book
(
    book_id integer NOT NULL,
    title text NOT NULL,
    isbn character varying(32) NOT NULL,
    publisher_id integer NOT NULL,
	  
	CONSTRAINT PK_book_book_id PRIMARY KEY(book_id)
);

ALTER TABLE book
ADD COLUMN price decimal CONSTRAINT CHK_book_price CHECK (price > 0);

INSERT INTO book
VALUES
(1, 'title', 'isbn', 1, -1.5);

-- DEFAULT

CREATE TABLE customer
(
	customer_id serial,
	full_name text,	
	status char DEFAULT 'r',
	
	CONSTRAINT PK_customer_id PRIMARY KEY(customer_id),
	CONSTRAINT CHK_customer_status CHECK (status = 'r' or status = 'p')
);

INSERT INTO customer
VALUES
(1, 'name');

SELECT *
FROM customer;

INSERT INTO customer
VALUES
(1, 'name', 'd');

ALTER TABLE customer
ALTER COLUMN status DROP DEFAULT;

ALTER TABLE customer
ALTER COLUMN status SET DEFAULT 'r';

-- Sequences

CREATE SEQUENCE seq;

SELECT nextval('seq');
SELECT currval('seq');
SELECT lastval();

--
SELECT setval('seq', 10);
SELECT currval('seq');
SELECT nextval('seq');

SELECT setval('seq', 16, false);
SELECT currval('seq');
SELECT nextval('seq');

--
CREATE SEQUENCE IF NOT EXISTS seq2 INCREMENT 16;
SELECT nextval('seq2');

--
CREATE SEQUENCE IF NOT EXISTS seq3
INCREMENT 16
MINVALUE 0
MAXVALUE 128
START WITH 0

SELECT nextval('seq3');

ALTER SEQUENCE seq3 RENAME TO seq4
ALTER SEQUENCE seq4 RESTART WITH 16
SELECT nextval('seq4');

DROP SEQUENCE seq4;

-- sequences and tables

DROP TABLE IF EXISTS book;

CREATE TABLE public.book
(
    book_id int NOT NULL,
    title text NOT NULL,
    isbn varchar(32) NOT NULL,
    publisher_id int NOT NULL,
	  
	CONSTRAINT PK_book_book_id PRIMARY KEY(book_id)
);

CREATE SEQUENCE IF NOT EXISTS book_book_id_seq
START WITH 1 OWNED BY book.book_id;

-- doesn't work
INSERT INTO book (title, isbn, publisher_id)
VALUES ('title', 'isbn', 1);

--we need to set default
ALTER TABLE book
ALTER COLUMN book_id SET DEFAULT nextval('book_book_id_seq');

--now should work
INSERT INTO book (title, isbn, publisher_id)
VALUES ('title', 'isbn', 1);

SELECT * 
FROM book;

INSERT INTO book (title, isbn, publisher_id)
VALUES ('title2', 'isbn2', 1);

SELECT * 
FROM book;

--BTW, we need the list of columns if we skip some of them inserting values
--so the following doesn't work
INSERT INTO book
VALUES ('title2', 'isbn2', 1);

--returning
INSERT INTO book (title, isbn, publisher_id)
VALUES ('title3', 'isbn3', 1)
RETURNING book_id;

-- INSERT INTO
INSERT INTO author
VALUES (10, 'John Silver', 4.5);

SELECT * FROM author;

INSERT INTO author(author_id, full_name)
VALUES
(12, 'Name 1'),
(13, 'Name 2'),
(14, 'Name 3');

SELECT *
INTO best_authors
FROM author
WHERE rating > 4.5;

SELECT * FROM best_authors;

-- UPDATE, DELETE, RETURNING

SELECT * FROM author;

UPDATE author
SET full_name = 'Elias', rating = 5
WHERE author_id = 1;

DELETE FROM author
WHERE rating < 4.5;

DELETE FROM author;

TRUNCATE TABLE author;

DROP TABLE book;

CREATE TABLE book
(
	book_id serial,
	title text NOT NULL,
	isbn varchar(32) NOT NULL,
	publisher_id int NOT NULL,
	
	CONSTRAINT PK_book_book_id PRIMARY KEY(book_id)
);

INSERT INTO book(title, isbn, publisher_id)
VALUES ('title', 'isbn', 3)
RETURNING *;

UPDATE author
SET full_name = 'Walter', rating = 5
WHERE author_id = 1
RETURNING author_id;

DELETE FROM author
WHERE rating = 5
RETURNING *;

-- ДЗ 2 по DDL-Решение
/*
1. Создать таблицу exam с полями:
- идентификатора экзамена - автоинкрементируемый, уникальный, запрещает NULL;- наименования экзамена - даты экзамена
2. Удалить ограничение уникальности с поля идентификатора
3. Добавить ограничение первичного ключа на поле идентификатора
4. Создать таблицу person с полями
- идентификатора личности (простой int, первичный ключ)- имя- фамилия
5. Создать таблицу паспорта с полями:
- идентификатора паспорта (простой int, первичный ключ)- серийный номер (простой int, запрещает NULL)- регистрация- ссылка на идентификатор личности (внешний ключ)
6. Добавить колонку веса в таблицу book (создавали ранее) с ограничением, проверяющим вес (больше 0 но меньше 100)
7. Убедиться в том, что ограничение на вес работает (попробуйте вставить невалидное значение)
8. Создать таблицу student с полями:
- идентификатора (автоинкремент)- полное имя- курс (по умолчанию 1)
9. Вставить запись в таблицу студентов и убедиться, что ограничение на вставку значения по умолчанию работает
10. Удалить ограничение "по умолчанию" из таблицы студентов
11. Подключиться к БД northwind и добавить ограничение на поле unit_price таблицы products (цена должна быть больше 0)
12. "Навесить" автоинкрементируемый счётчик на поле product_id таблицы products (БД northwind). Счётчик должен начинаться с числа следующего за максимальным значением по этому столбцу.
13. Произвести вставку в products (не вставляя идентификатор явно) и убедиться, что автоинкремент работает. Вставку сделать так, чтобы в результате команды вернулось значение, сгенерированное в качестве идентификатора.
*/

DROP TABLE exam;
CREATE TABLE exam
(
	exam_id serial UNIQUE NOT NULL,
	exam_name varchar(256),
	exam_date date
);

ALTER TABLE exam
DROP CONSTRAINT exam_exam_id_key;

ALTER TABLE exam
ADD PRIMARY KEY(exam_id);


CREATE TABLE person
(
	person_id int NOT NULL,
    first_name varchar(64) NOT NULL,
    last_name varchar(64) NOT NULL,    
    CONSTRAINT pk_person_id PRIMARY KEY (person_id)
);

CREATE TABLE passport
(
	passport_id int,
    serial_number int NOT NULL,
    registration text NOT NULL,
	person_id int NOT NULL,
	
    CONSTRAINT pk_passport_serial_number PRIMARY KEY (passport_id),
	CONSTRAINT FK_passport_person FOREIGN KEY (person_id) REFERENCES person(person_id)
);

ALTER TABLE book
ADD COLUMN weight decimal CONSTRAINT CHK_book_weight CHECK (weight > 0 AND weight < 100);

INSERT INTO book
VALUES
(1, 'title', 'isbn', 1, 120.5, 120);

CREATE TABLE student
(
	student_id serial,
	full_name varchar,		
	grade int DEFAULT 1
);

INSERT INTO student
VALUES
(1, 'vasia');

SELECT *
FROM student;

ALTER TABLE student
ALTER COLUMN DROP DEFAULT;

ALTER TABLE products
ADD CONSTRAINT CHK_products_price CHECK(unit_price > 0);

SELECT MAX(product_id) FROM products;

CREATE SEQUENCE IF NOT EXISTS products_product_id_seq
START WITH 78 OWNED BY products.product_id;


ALTER TABLE products
ALTER COLUMN product_id SET DEFAULT nextval('products_product_id_seq')

INSERT INTO products(product_name, supplier_id, category_id, quantity_per_unit, 
					 unit_price, units_in_stock, units_on_order, reorder_level, discontinued)
VALUES
('prod', 1, 1, 10, 20, 20, 10, 1, 0)
RETURNING product_id;

