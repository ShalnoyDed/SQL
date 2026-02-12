-- Создание таблицы
/* 
CREATE TABLE band (
     band_id INTEGER,
	 name    VARCHAR,
	 year    SMALLINT,
	 comment VARCHAR
);
*/
-- Первичный ключ и внешний ключ
/* 
CREATE TABLE band (
     band_id INTEGER NOT NULL
	              PRIMARY KEY,
	 name    VARCHAR,
	 year    SMALLINT,
	 comment VARCHAR
);

CREATE TABLE album (
     album_id INTEGER,
	 name     VARCHAR
	 band_id  INTEGER 
	 REFERENCES band(band_id),
	 year     SMALLINT
	 );
*/


-- Упражнение 1
/*
Выберите строки из таблицы band, которые в колонке “name" содержат значение 'Led Zeppelin'.
Выведите в результат запроса только колонки “band_id”, “name” и “year”.
*/

SELECT band_id, name, year 
  FROM band
 WHERE name = 'Led Zeppelin'

-- Шаг 2
/*
Для найденного на шаге 1 значения “band_id”, выберите соответствующие строки из таблицы album. Сколько строк вернул запрос?
*/
SELECT *
  FROM album
 WHERE band_id = 388

-- Упражнение 2
/*
В предыдущем упражнении 1 мы написали 2 запроса:
• Запрос, выбирающий строки из таблицы band, которые в колонке “name" содержат значение 'Led Zeppelin'.
• Запрос, который для найденного ранее значения “band_id” выбирает соответствующие альбомы из таблицы album.
Теперь объедините эти два запроса в единый запрос: выберите строки из таблицы альбомов album, для которых колонка “band_id” принимает значения, соответствующие значениям “band_id” из таблицы band, где колонка name принимает значение 'Led Zeppelin'.
*/
SELECT *
  FROM album
 WHERE band_id in /*=*/ (
		SELECT band_id
		  FROM band
		 WHERE name = 'Led Zeppelin'
		 )

/*
SELECT *
  FROM album
 WHERE band_id in (
		SELECT band_id
		  FROM band
		 WHERE name = 'Icarus'
		 )
*/

-- Комментарии
SELECT band_id, 
	   name,
--	   upper(name) AS u_name,
	   year/*,
	   substring(name, 1, 1) AS first_letter*/
  FROM 
       band
 WHERE 
       1 = 1
   AND name = upper(name) -- название написано заглавными буквами
--   AND year in (2000, 2001)
   AND substring(name, 1, 1) BETWEEN 'A' AND 'Z' -- перва буква названия заглавная буква

-- Неравенства и NULL
SELECT *
  FROM mytable_int
  WHERE a != b
     OR (a IS NULL     AND b IS NOT NULL)
	 OR (a IS NOT NULL AND b IS NULL)

-- Упражнение 3
/*
Выберите из таблицы band музыкальные группы с названием Icarus.
Это яркий пример музыкальных групп разных лет и разных стран, имеющих одно и то же название.
Выберите из таблицы band только те музыкальные группы с названием Icarus, которые содержат неопределенное значение NULL в колонке “year”.
*/

SELECT *
  FROM band
 WHERE name = 'Icarus'
   AND year IS NULL

-- NOT IN и значение NULL
SELECT band_id, name
  FROM band
 WHERE band_id NOT IN
      (SELECT id
	     FROM list1
		--WHERE id IS NOT NULL
	  )
-- Функция COALESCE(a, -1) - Замена NULL на другое значение

/* Группировка данных
Мини задачи по GROUP BY - Шаг 1 
Подсчитайте общее количество строк в таблице band.
*/ 
SELECT COUNT(*)
  FROM band

-- Мини задачи по GROUP BY - Шаг 2
/*
В таблице band есть колонка year - год основания музыкальной группы.
Для каждого года подсчитайте количество музыкальных групп, основанных в том или ином году.
*/
  SELECT year, COUNT(*)
    FROM band
GROUP BY year

-- Мини задачи по GROUP BY - Шаг 3
/*
Добавьте в предыдущий запрос фильтр, чтобы подсчитать количество музыкальных групп только за 1900 год.
*/
  SELECT year, COUNT(*)
    FROM band
   WHERE year = 1900
GROUP BY year

-- Мини задачи по GROUP BY - Шаг 4
/*А теперь сделайте обратное действие - уберите агрегацию данных, чтобы посмотреть названия этих трёх музыкальных групп, 
которые были основаны в 1900-м году.
*/
SELECT * --year, COUNT(*)
  FROM band
 WHERE year = 1900
-- GROUP BY year

-- Мини задачи по функциям агрегации - Шаг 1
/*
Подсчитайте суммарное количество альбомов двумя разными способами и сравните результаты:
•	по таблице band_extended, найдя сумму значений колонки n_albums
•	по таблице album, подсчитав количество строк в таблице
*/
SELECT * --SUM(n_albums), COUNT(*)
  FROM band_extended

SELECT COUNT(*)
  FROM album
  
-- Мини задачи по функциям агрегации - Шаг 2
/*В таблице band_extended каждая строка - это отдельная музыкальная группа. 
Найдите количество музыкальных групп, выпустивших хотя бы один альбом, 
а также вычислите среднее количество альбомов на одну музыкальную группу
*/
SELECT AVG(n_albums),
       SUM(n_albums),
	   COUNT(n_albums),
	   SUM(n_albums)*1.0/COUNT(n_albums)
  FROM band_extended
 WHERE n_albums > 0

-- Мини задачи по функциям агрегации - Шаг 3
/*
Вычислите среднее количество альбомов на одну музыкальную группу по всем музыкальным группам - включая тех, 
которые не выпустили ни одного альбома.
*/
SELECT AVG(n_albums),
       SUM(n_albums),
	   COUNT(n_albums),
	   SUM(n_albums)*1.0/COUNT(n_albums)
  FROM band_extended

-- Упражнение 4, Шаг 1
/*
Выберите строки из таблицы band, выполните группировку строк по названию группы, и посчитайте количество строк для каждого названия группы. 
*/
  SELECT name,
         COUNT(*)
    FROM band
GROUP BY 1

-- Упражнение 4, Шаг 2
/*
Добавьте в предыдущий запрос фильтр, чтобы найти только те названия групп, для которых нашлось две и более строки.
*/
  SELECT name,
         COUNT(*)
    FROM band
GROUP BY 1
  HAVING COUNT(*) >= 2

-- Упражнение 4, Шаг 3
/*
Добавьте в запрос сортировку строк по колонке с количеством строк для каждого названия музыкальной группы. 
Сделайте сортировку по убыванию этой колонки - так, чтобы наибольшие значения оказались наверху результата запроса.
*/
  SELECT name,
         COUNT(*)
    FROM band
GROUP BY 1
  HAVING COUNT(*) >= 2
ORDER BY 2 DESC

-- Упражнение 4, Шаг 4
/*
Давайте применим аналогичный приём, чтобы найти музыкальные группы с наибольшим количеством альбомов.
Выберите строки из таблицы альбомов album, выполнив группировку данных по номеру музыкальной группы band_id. 
Для каждого номера музыкальной группы, посчитайте количество альбомов.
Сделайте сортировку данных по второй колонке запроса, по убыванию, 
чтобы наверху результата запроса оказался номер музыкальной группы с наибольшим количеством альбомов.
Возьмите номер band_id для музыкальной группы с наибольшим количеством альбомов. 
Найдите её название в таблице band по номеру band_id.
Сначала сделайте это с помощью отдельного запроса к таблице band.
А затем сложное задание - сделайте это с помощью единого запроса к таблицам band и album 
*/

  SELECT band_id, COUNT(*)
    FROM album 
GROUP BY 1
ORDER BY 2 DESC

SELECT *
  FROM band
 WHERE band_id = 562672

SELECT *
  FROM band
 WHERE band_id IN (
		SELECT band_id
		  FROM (
				SELECT band_id, COUNT(*)
				  FROM album 
				GROUP BY 1
				ORDER BY 2 DESC
				) as table_1
		 LIMIT 1 
 	  )

-- Упражнение 4, Шаг 4 (вариант 2)
SELECT *
  FROM band
 WHERE band_id IN ( 
		SELECT band_id
		  FROM album 
		GROUP BY 1
		HAVING COUNT(*) = (
				SELECT MAX(counter)
				  FROM (
						  SELECT band_id, COUNT(*) as counter	
						    FROM album 
						  GROUP BY 1
				       ) as table_1
			   			  )
	  			  )
	  
-- Упражнение 5, Шаг 1
/*
Напишите запрос, выбирающий все колонки из таблицы band с условием name = 'Led Zeppelin'.
*/
SELECT * 
  FROM band as b
 WHERE b.name = 'Led Zeppelin'
 
SELECT *
  FROM album
  WHERE band_id = 388
  
-- Упражнение 5, Шаг 2
/*
Модифицируйте запрос - добавьте в запрос соединение с таблицей album по колонке “band_id”. 
Выберите в результат все колонки. Обратите внимание, что в результат запроса попадают колонки из обеих таблиц.
*/
	SELECT * 
	  FROM band as b
INNER JOIN album as a
		ON a.band_id = b.band_id
     WHERE b.name = 'Led Zeppelin'

-- проверка первичного ключа и внешнего ключа
SELECT COUNT(*), COUNT(DISTINCT band_id)
  FROM band

SELECT COUNT(*)
  FROM album
 WHERE band_id NOT IN (
		SELECT band_id
		  FROM band
		 WHERE band_id IS NOT NULL)
    OR band_id IS NULL	
-- 0
/*
В этом упражнении мы выведем информацию о том, сколько альбомов выпустила группа Led Zeppelin в каждом году. 
Но в те года, когда альбомов не было, мы выведем количество альбомов 0. 
Для этого, кроме таблицы album, мы будем также использовать ещё одну таблицу, calendar_year, и внешнее соединение таблиц.
*/
-- Упражнение 6, Шаг 1
/*
Выберите из таблицы album все альбомы группы Led Zeppelin, выбрав их по условию band_id=388. 
Отсортируйте данные по возрастанию колонки year. Обратите внимание, что в 1969 году они выпустили сразу два альбома.
*/
  SELECT *
    FROM album
   WHERE band_id = 388
ORDER BY year

-- Упражнение 6, Шаг 2
/*
Сделайте в предыдущем запросе группировку по колонке year, чтобы посчитать количество альбомов в каждом году. 
Отсортируйте результат по колонке year.
*/
  SELECT year, COUNT(*)
    FROM album
   WHERE band_id = 388
GROUP BY year
ORDER BY year

-- Упражнение 6, Шаг 3
/*
Давайте сделаем список лет непрерывным.
Для этого сначала напишите отдельный запрос - выберите из таблицы calendar_year все строки, 
где колонка year принимает значения между 1969 и 1982.
Отсортируйте результат по колонке year.
*/
  SELECT *
    FROM calendar_year
   WHERE year BETWEEN 1969 AND 1982
ORDER BY year

-- Упражнение 6, Шаг 4
/*
Теперь пришло время для внешнего соединения таблиц (outer join).
Выполните внешнее соединение таблицы calendar_year и album по колонке year. 
Выберите LEFT OUTER JOIN или RIGHT OUTER JOIN так, чтобы основной таблицей была таблицы calendar_year.
Из таблицы calendar_year выберите только года от 1969 по 1982.
Из таблицы album выберите альбомы музыкальной группы с номером 388.
Подсказка: условие на выборку номера группы 388 укажите не в условии фильтрации строк WHERE, а добавьте его с помощью AND в условие соединения таблиц.
Отсортируйте результат по колонке year таблицы calendar_year.

*/
   SELECT *
     FROM calendar_year as c
LEFT JOIN album as a
	   ON c.year = a.year
	  AND a.band_id = 388
    WHERE c.year BETWEEN 1969 AND 1982
 ORDER BY c.year

-- Упражнение 6, Шаг 5
/*
Для каждого года посчитайте количество альбомов, выпущенных группой Led Zeppelin в этом году.
*/
   SELECT c.year, COUNT(a.album_id), COUNT(*)
     FROM calendar_year as c
LEFT JOIN album as a
	   ON c.year = a.year
	  AND a.band_id = 388
    WHERE c.year BETWEEN 1969 AND 1982
 GROUP BY c.year
 ORDER BY c.year

-- В подзапросе
SELECT table_1.c_year, COUNT(table_1.album_id)
  FROM (
		   SELECT c.year as c_year,
		   		  a.album_id, a.name, a.band_id,
				  a.year as a_year
		     FROM calendar_year as c
		LEFT JOIN album as a
			   ON c.year = a.year
			  AND a.band_id = 388
		    WHERE c.year BETWEEN 1969 AND 1982
       ) AS table_1
GROUP BY 1 
ORDER BY 1

-- INNER JOIN, LEFT, RIGHT, FULL, CROSS Иерархия

-- Упражнение 7, Шаг 1
/*
Выберите из таблицы music_instrument инструмент с номером id=1.
Отобразите только колонки id и name.
*/
SELECT l_1.id, l_1.name
  FROM music_instrument as l_1
 WHERE l_1.id = 1 

-- Упражнение 7, Шаг 2
/*
Добавьте в запрос внешнее соединение с этой же таблицей, чтобы найти все дочерние инструменты для инструмента wind instruments.
Используйте алиасы колонок, чтобы задать дочерним колонкам названия child_id и child_name.
*/
   SELECT l_1.id, l_1.name,
   		  l_2.id as child_id, l_2.name as child_name
     FROM music_instrument as l_1
LEFT JOIN music_instrument as l_2 ON l_2.parent_id = l_1.id
    WHERE l_1.id = 1

-- Упражнение 7, Шаг 3
/*
Для каждой найденной строки, найдите их дочерние инструменты.
Используйте дополнительное внешнее соединение с той же самой таблицей.
Для вновь добавленной таблицы используйте названия колонок grandchild_id и grandchild_name.
Отсортируйте строки сначала по колонке name, затем по child_name, и наконец затем по grandchild_name. 
Это позволит визуально увидеть, какие инструменты относятся к brass, какие к organ и какие к woodwind.
*/
   SELECT l_1.id, l_1.name,
   		  l_2.id as child_id, l_2.name as child_name,
		  l_3.id as grandchild_id, l_3.name as grandchild_name,
		  l_4.id as l4_id, l_4.name as l4_name,
		  l_5.id as l5_id, l_5.name as l5_name
     FROM music_instrument as l_1
LEFT JOIN music_instrument as l_2 ON l_2.parent_id = l_1.id
LEFT JOIN music_instrument as l_3 ON l_3.parent_id = l_2.id
LEFT JOIN music_instrument as l_4 ON l_4.parent_id = l_3.id
LEFT JOIN music_instrument as l_5 ON l_5.parent_id = l_4.id
    WHERE l_1.id = 1  
 ORDER BY l_1.name, child_name, grandchild_name, l_4.name, l_5.name
----------------------------------------------------------------------
   SELECT count(l_1.id) as counter_l_1_id,
   		  count(l_2.id) as counter_l_2_id,
		  count(l_3.id) as counter_l_3_id,
		  count(l_4.id) as counter_l_4_id,
		  count(l_5.id) as counter_l_5_id
     FROM music_instrument as l_1
LEFT JOIN music_instrument as l_2 ON l_2.parent_id = l_1.id
LEFT JOIN music_instrument as l_3 ON l_3.parent_id = l_2.id
LEFT JOIN music_instrument as l_4 ON l_4.parent_id = l_3.id
LEFT JOIN music_instrument as l_5 ON l_5.parent_id = l_4.id
    WHERE l_1.id = 1  
-- ORDER BY l_1.name, child_name, grandchild_name, l_4.name, l_5.name

	/* Операторы множеств UNION ALL объединение строк из обеих таблиц,  без all устранение дубликатов
*/
   SELECT *
     FROM album_small
	UNION ALL
   SELECT *
     FROM album_archive
 ORDER BY name 

SELECT 'album' as table_name, COUNT(*) FROM album
UNION ALL
SELECT 'band'  as table_name, COUNT(*) FROM band
ORDER BY table_name

/* EXCEPT ALL (MINUS), EXCEPT сначала устраняет дубликаты, затем вычитает
*/

    SELECT *
      FROM album_small
EXCEPT ALL 
    SELECT *
	  FROM album_archive
  ORDER BY name
  
/* INTERSECT ALL пересечение множеств строк, возвращает строки которые присутствуют в обоих селетках
*/

       SELECT *
         FROM album
INTERSECT ALL
       SELECT*
         FROM album_archive

-- Упражнение 8, Шаг 1
/*
Найдите номера всех музыкальных групп, которые выпустили альбомы с названием Now. Выберите только колонку band_id.
*/
SELECT band_id
  FROM album
 WHERE name = 'Now'

-- Упражнение 8, Шаг 2
/*
Найдите номера всех музыкальных групп, которые выпустили альбомы с названием The Collection.
*/
SELECT band_id
  FROM album
 WHERE name = 'The Collection'

-- Упражнение 8, Шаг 3
/*
А теперь найдите номера музыкальных групп, которые встречаются и в первом, и во втором списке (на шаге 1 и 2).
Выберите в каждом из предыдущих двух запросов только колонку band_id, и найдите пересечение этих двух списков
*/
SELECT band_id FROM album WHERE name = 'Now'
INTERSECT
SELECT band_id FROM album WHERE name = 'The Collection'

-- Упражнение 8, Шаг 4
/*
На предыдущем шаге мы получили только номера музыкальных групп.
Давайте также найдём их названия.
Для этого выберите строки из таблицы band, для которых колонка band_id принимает найденные значения.
Подсказка: используйте IN и подзапрос.
*/
SELECT *
  FROM band
 WHERE band_id IN (
		SELECT band_id FROM album WHERE name = 'Now'
		INTERSECT
		SELECT band_id FROM album WHERE name = 'The Collection'
      )

SELECT *
  FROM album
 WHERE band_id = 15916

SELECT *
  FROM album
 WHERE band_id = 5196

-- Функции и операторы
-- для числовых типов данных

SELECT n_albums, 
       n_bands,
       n_albums / NULLIF(n_bands, 0),
	   CAST(n_albums as numeric) / NULLIF(n_bands, 0),
	   ROUND(CAST(n_albums as numeric) / NULLIF(n_bands, 0), 3),
	   FLOOR(CAST(n_albums as numeric) / NULLIF(n_bands, 0)),
	   CEILING(CAST(n_albums as numeric) / NULLIF(n_bands, 0))
  FROM (
		SELECT COUNT(*) AS n_albums,
			   COUNT(DISTINCT band_id) as n_bands
		  FROM album
       ) as table_1

SELECT COUNT(DISTINCT year)
  FROM album
 WHERE year IS NULL

-- LIKE '%%' - % любое количество символов
--			  - _ один символ
SELECT *
  FROM band
 WHERE name LIKE '% of %'

-- Экранирование LIKE
SELECT *
  FROM band
 WHERE name LIKE '%F%%' ESCAPE 'F'

-- Substring поиск подстроки в строке (номер символа, длина), возвращает слово или пустую строку
SELECT SUBSTRING('This is a book', 11, 4),
	   SUBSTRING('This is a book', 22, 3)

-- Character_lenght возвращает кол-во символов в строке
SELECT char_length('This is a book')

-- POSITION возвращает номер символа или 0
SELECT POSITION('book' in 'This is a book'),
	   POSITION('red' in 'This is a book')

SELECT name,
	   --
       position (' ' in name),
       substring(name, 1, position (' ' in name)-1) as first_name,
	   substring(name, position (' ' in name)+1)   as last_name,
	   --
	   char_length(name),
	   char_length(substring(name, 1, position (' ' in name)-1)) as first_name_length,
	   char_length(substring(name, position (' ' in name)+1)) as last_name_length
  FROM person
 WHERE position (' ' in name) > 0
--   AND name = 'Bob Ashley'

-- TRIM отбрасывание символов
SELECT TRIM(' BOOK '),
       TRIM('x' from 'xxBOOKxx'),
	   TRIM(leading 'x' from 'xxBOOKxx'),
	   TRIM(trailing 'x' from 'xxBOOKxx')

-- LOWER UPPER приведение к нижнему верхнему регистру
SELECT LOWER('This is a BOOK'),
       UPPER('This is a BOOK')

-- Для даты и времени to_date, to_timestamp
SELECT to_date('2018-12-31', 'yyyy-mm-dd'),
       to_date('31-12-2018', 'dd-mm-yyyy')
SELECT to_timestamp('2018-12-31 23:59:59', 'yyyy-mm-dd hh24:mi:ss')	 

-- to_char
SELECT to_char(date '2018-12-31', 'yyyy-mm-dd')

-- current_date, current_time, current_timestamp
SELECT current_date,
       current_time,
	   current_timestamp

-- EXTRACT
SELECT EXTRACT(year from date '2018-12-31'),
       EXTRACT(month from date '2018-12-31'),
	   EXTRACT(day from date '2018-12-31')

-- Упражнение 9, Шаг 1
/*
Найдите музыкальные группы, в названии которых (в любом месте названия) встречается слово magic, маленькими буквами.
Отсортируйте строки по названию.
*/
-- Вариант 1 
SELECT *
  FROM band
 WHERE name LIKE '%magic%'
ORDER BY name

-- Вариант 2 
SELECT *
  FROM band
 WHERE position('magic' in name) > 0
ORDER BY name

-- Упражнение 9, Шаг 2
/*
Найдите музыкальные группы, в названии которых (в любом месте названия) встречается слово magic, 
написанное любыми буквами - всеми строчными буквами, всеми заглавными буквами, первая буква заглавная и остальные
строчные и т.д.
Например, группы “Automagic" и “Blue Magic” должны попасть в результат запроса.
Отсортируйте строки по названию.
Должно найтись 77 таких музыкальных групп.
*/
-- Вариант 1 
SELECT *
  FROM band
 WHERE lower(name) LIKE '%magic%'
--     upper(name) LIKE '%MAGIC%'
ORDER BY name

-- Вариант 2 
SELECT *
  FROM band
 WHERE position('MAGIC' in upper(name)) > 0
ORDER BY name

-- Упражнение 9, Шаг 3
/*
Выберите из таблицы person только тех музыкальных исполнителей, чьи имена начинаются с заглавной английской буквы.
Подсказка: используйте функцию SUBSTRING.
Подсчитайте количество таких музыкальных исполнителей, и сравните его с общим количеством строк в таблице person.
*/
SELECT COUNT(*)
 FROM (
		SELECT name, substring(name,1,1) as first_letter
		  FROM person
		 WHERE substring(name,1,1) between 'A' and 'Z'
      ) as table_1
-- 154 726

SELECT COUNT(*)
  FROM person
-- 169 467

-- Упражнение 9, Шаг 4
/*
Для каждой заглавной английской буквы посчитайте количество музыкальных исполнителей, чьё имя начинается с этой буквы.
Отсортируйте результат таким образом, чтобы наверху оказались буквы с наибольшим количеством.
*/
SELECT substring(name,1,1) as first_letter, COUNT(*)
  FROM person
 WHERE substring(name,1,1) between 'A' and 'Z'
GROUP BY 1
ORDER BY 2 desc

-- с помощью подзапроса
SELECT first_letter, COUNT(*)
 FROM (
		SELECT name, substring(name,1,1) as first_letter
		  FROM person
		 WHERE substring(name,1,1) between 'A' and 'Z'
      ) as table_1
GROUP BY 1
ORDER BY 2 desc	  

-- Упражнение 9, Шаг 5
/*
Выберите из таблицы person следующих музыкальных исполнителей:
- колонка name начинается с заглавной английской буквы (как на шаге 3 и 4)
- в колонке name содержится пробел (подсказка: используйте LIKE)
Для таких музыкантов возьмите значение из колонки name, и извлеките только символы от начала и до первого пробела. 
Например, для Bob Ashley возьмите только Bob, для Michelle Nichol возьмите только Michelle и т.д.
Это имена музыкантов.
Для каждого имени музыканта, посчитайте количество музыкантов с таким именем. 
Отсортируйте результат так, чтобы сверху оказались самые популярные имена.
*/

SELECT substring(name, 1, position (' ' in name)-1), COUNT(*)
  FROM person
 WHERE substring(name,1,1) between 'A' and 'Z'
   AND name LIKE '% %'
GROUP BY 1
ORDER BY 2 desc

-- Изменение данных INSERT, UPDATE, DELETE
-- INSERT
CREATE TABLE band(
	band_id  INTEGER
	name     VARCHAR
	year     SMALLINT
	comment  VARCHAR
)

INSERT INTO band (band_id, name, year, comment)
          VALUES (303, 'The Beatles', 1957,'')
		  
/* 
INSERT INTO band (band_id, name, year)
     SELECT...
	   FROM table
		  
COPY band FROM '/tmp/band'

CREATE TABLE band AS
	SELECT...
	  FROM table
*/

-- Обновление данных UPDATE
UPDATE band
   SET comment = 'Rock band'
 WHERE name = 'Metallica'

UPDATE band as t
   SET name = t2.name
  FROM band_old as t2
 WHERE t.band_id = t2.band_id

-- Удаление данных DELETE
DELETE
  FROM band
 WHERE name = 'Metallica'

-- Упражнение 10, Шаг 1
CREATE TABLE band_extended_backup AS
SELECT * FROM band_extended

SELECT COUNT(*)
FROM band_extended_backup

-- Упражнение 10, Шаг 2
/*
Этот шаг тоже подготовительный. В таблице band_extended есть колонка n_albums, 
которая содержит суммарное количество музыкальных альбомов для каждой музыкальной группы. 
Например, для Metallica в этой таблице одна строка, и в колонке n_albums число 11. 
А в таблице album для Metallica уже не одна, а одиннадцать строк - по одной строке на каждый альбом.
Давайте проверим, что количество альбомов в этих двух таблицах совпадает.
Для этого:
- найдите сумму колонки n_albums в таблице band_extended, для всех музыкальных групп
- найдите общее количество альбомов в таблице album.
Эти две цифры должны совпадать.
*/
SELECT * FROM band_extended_backup WHERE name = 'Metallica' 
-- band_id = 93, n_albums = 11
SELECT * FROM album WHERE band_id = 93
-- 11
SELECT SUM(n_albums) FROM band_extended
-- 121918
SELECT COUNT(*) FROM album
-- 121918

-- Упражнение 10, Шаг 3
/*
Выполните изменение существующих данных (update) - найдите в таблице band_extended строку для Metallica, 
и поменяйте в колонке n_albums значение 11 на значение NULL.
Обратите внимание, что это изменение нужно внести только в одну строку этой таблицы.
Проверьте результат - выберите эту строку для Metallica с помощью отдельного запроса SELECT.
Также проверьте общую сумму в колонке n_albums для всех строк таблицы.
Она должна отличаться на 11 от суммы, найденной на шаге 2.
*/
UPDATE band_extended
   SET n_albums = NULL
 WHERE name = 'Metallica'

SELECT * FROM band_extended WHERE name = 'Metallica'

-- Упражнение 10, Шаг 4
/*
Вставьте в таблицу band_extended новую строку со следующими значениями:
Проверьте с помощью отдельного SELECT, что строка была добавлена в таблицу.
Далее проверьте количество строк в таблице. Раньше было 82928. Теперь должно стать 82929.
*/

SELECT * FROM band_extended WHERE band_id = -100

INSERT INTO band_extended
VALUES (-100, 'My Test Music Group', 2000,'My comment', 25, 54)

SELECT COUNT(*) FROM band_extended;
-- 82929

-- Упражнение 10, Шаг 5
/*
И наконец, удалите из таблицы band_extended строку для музыкальной группы Queen.
После того, как строка удалена, попробуйте выбрать её с помощью отдельного запроса SELECT. 
Этот SELECT должен вернуть ноль строк - это и будет означать, что строка была успешно удалена.
Проверьте количество строк в таблице. После предыдущего шага было 82929. Теперь должно стать 82928.
*/

SELECT * FROM band_extended WHERE name = 'Queen'

DELETE FROM band_extended WHERE name = 'Queen'

SELECT * FROM band_extended WHERE name = 'Queen'
-- 82928

-- Поиск расхождений между таблицами
SELECT COUNT(*) FROM album
-- 121 918
SELECT SUM(n_albums) FROM band_extended
-- 121 918

SELECT * FROM album WHERE band_id = -100
-- 0 (no rows)
SELECT * FROM band_extended WHERE band_id = -100
-- 25

SELECT * FROM album WHERE band_id = 93
-- 11
SELECT n_albums FROM band_extended WHERE band_id = 93
-- NULL

SELECT * FROM album WHERE band_id IN (SELECT band_id FROM band WHERE name = 'Queen')
-- 14
SELECT n_albums FROM band_extended WHERE name = 'Queen'
-- NULL
-------------------------
-- band_id: -100; 93; 192
-------------------------

SELECT band_id, COUNT(*) as album_count
  FROM album
GROUP BY 1

SELECT band_id, n_albums as album_count
  FROM band_extended
 WHERE n_albums > 0
 
SELECT * FROM band_extended WHERE band_id = 1047484 --0
SELECT * FROM album WHERE band_id = 1047484 -- no rows

-----------------------------------------
SELECT band_id, COUNT(*) as album_count
  FROM album
GROUP BY 1
EXCEPT
SELECT band_id, n_albums as album_count
  FROM band_extended
 WHERE n_albums > 0
 -- 93
 -- 192

SELECT band_id, n_albums as album_count
  FROM band_extended
 WHERE n_albums > 0
EXCEPT
SELECT band_id, COUNT(*) as album_count
  FROM album
GROUP BY 1
-- -100

-------------------------------
SELECT *
  FROM (
	SELECT band_id, n_albums as album_count
	  FROM band_extended
	 WHERE n_albums > 0 OR n_albums IS NULL
       ) as table_1
FULL JOIN 
       (
	SELECT band_id, COUNT(*) as album_count
	  FROM album
	GROUP BY 1
       ) as table_2
ON table_1.band_id = table_2.band_id
WHERE table_1.album_count != table_2.album_count
   OR (table_1.album_count IS NULL     AND table_2.album_count IS NOT NULL)
   OR (table_1.album_count IS NOT NULL AND table_2.album_count IS NULL)
-------------------------------------------------------------------
CREATE TABLE table_comparison AS
SELECT table_1.band_id as band_id_band_extended,
       table_1.album_count as album_count_band_extended,
	   table_2.band_id as band_id_album,
       table_2.album_count as album_count_album
  FROM (
		SELECT band_id, n_albums as album_count
		  FROM band_extended
		 WHERE n_albums > 0 OR n_albums IS NULL
	    ) as table_1
FULL JOIN 
       (
		SELECT band_id, COUNT(*) as album_count
		  FROM album
		GROUP BY 1
	   ) as table_2
ON table_1.band_id = table_2.band_id
WHERE table_1.album_count != table_2.album_count
   OR (table_1.album_count IS NULL     AND table_2.album_count IS NOT NULL)
   OR (table_1.album_count IS NOT NULL AND table_2.album_count IS NULL)

SELECT *
  FROM table_comparison


-- band_id = 93;
-- UPDATE

UPDATE band_extended as band_alias
   SET n_albums = table_1.album_count
  FROM (
		SELECT band_id, COUNT(*) as album_count
	      FROM album
		GROUP BY 1  
		) as table_1
 WHERE band_alias.band_id = table_1.band_id
   AND band_alias.band_id IN (
							SELECT band_id_band_extended
							  FROM table_comparison
							 WHERE band_id_band_extended IS NOT NULL
							   AND band_id_album IS NOT NULL
      )
	  
-- BAND_ID = -100
-- DELETE изи заменить 25 на 0

DELETE
  FROM band_extended
 WHERE band_id IN (
				SELECT band_id_band_extended
				  FROM table_comparison
				 WHERE band_id_band_extended IS NOT NULL
				   AND band_id_album IS NULL
      )
-- band_id = 192
-- INSERT
  
INSERT INTO band_extended (band_id, name, year, comment, n_albums, n_songs) 
SELECT b.band_id, b.name, b.year, b.comment,
       COALESCE(albums.album_count,0) as n_albums,
	   /*COALESCE(songs.song_count,0)*/ NULL as n_songs
  FROM band as b
LEFT JOIN (
	        SELECT band_id, COUNT(*) as album_count
		      FROM album
			GROUP BY 1
           ) as albums
		 ON albums.band_id = b.band_id  
/* LEFT JOIN (
	        SELECT band_id, COUNT(*) as song_count
		      FROM song
			GROUP BY 1
           ) as songs
		 ON songs.band_id = b.band_id */		   
WHERE b.band_id IN (
				SELECT band_id_album
				  FROM table_comparison
				 WHERE band_id_band_extended IS NULL
				   AND band_id_album IS NOT NULL
)

SELECT COUNT(*)
FROM band_extended_backup

DELETE FROM band_extended;
INSERT INTO band_extended SELECT * FROM band_extended_backup;

SELECT COUNT(*)
FROM band_extended

-- CASE
-- Пример без CASE
SELECT person_id, name, position(' ' in name) as space_position,
       substring(name, 1, position(' ' in name)-1) as first_name
  FROM person
 WHERE name LIKE '% %'
UNION ALL
SELECT person_id, name, position(' ' in name) as space_position,
       name as first_name
  FROM person
 WHERE NOT (name LIKE '% %')
-- тоже самое с CASE работает быстрее и выглядит лаконичней
SELECT person_id, name, position(' ' in name) as space_position,
       CASE WHEN name LIKE '% %' THEN substring(name, 1, position(' ' in name)-1) 
	   ELSE                           name 
	   END
	   as first_name
  FROM person

SELECT band_id, COUNT(*)
  FROM album
 WHERE band_id in (93, 192)
GROUP BY 1

-- 93: 11, 
-- 192: 14

SELECT SUM(b_93) as b_93, SUM (b_192) as b_192, SUM(total) as total
  FROM (
	SELECT COUNT(*) as b_93, cast(NULL as bigint) as b_192, cast(NULL as bigint) as total
	  FROM album
	 WHERE band_id in (93)
	UNION ALL
	SELECT NULL as b_93, COUNT(*) as b_192, NULL as total
	  FROM album
	 WHERE band_id in (192)
	UNION ALL
	SELECT NULL as b_93, NULL as b_192, COUNT(*) total
	  FROM album
	 WHERE band_id in (93, 192)
	  ) as table_1
	  
-- Хочу записать по другому
-- 93 192 total
-- 11 14    25

-- С помощью CASE
SELECT album_id, name, band_id,
       CASE WHEN band_id=93 THEN 1 ELSE 0 END as b_93, 
       CASE WHEN band_id=192 THEN 1 ELSE 0 END as b_192, 
	   1 as total
  FROM album
 WHERE band_id in (93, 192)

SELECT -- album_id, name, band_id,
       SUM(CASE WHEN band_id=93 THEN 1 ELSE 0 END) as b_93, 
       SUM(CASE WHEN band_id=192 THEN 1 ELSE 0 END) as b_192, 
	   COUNT(*) as total
  FROM album
 WHERE band_id in (93, 192)
------------------------------
SELECT band_category, COUNT(*)
  FROM (
		SELECT CASE WHEN band_id=93  THEN '1. band_93'
		            WHEN band_id=192 THEN '2. band_192'
					ELSE                  '3. all other bands'
			   END as band_category,
				a.*
		  FROM album as a
       ) as table_1
GROUP BY 1
ORDER BY 1 

-- Еще пример
SELECT a, b,
       CASE WHEN a = b THEN 'a = b'
	        WHEN a > b THEN 'a > b'
			WHEN a < b THEN 'a < b'
			ELSE            'UNKNOWN'
	   END as comparison,
	   -- большее значение
	   CASE WHEN a = b THEN a
	        WHEN a > b THEN a
			WHEN a < b THEN b
			WHEN a IS NOT NULL and b IS NULL THEN a
			WHEN a IS NULL and b IS NOT NULL THEN b
			ELSE NULL
	   END as comparison_1,
	   greatest(a, b)
  FROM mytable_int

-- Упражнение 11, Шаг 1
/*
Выполните внутреннее соединение таблиц album и band. Выберите врезультат запроса следующие колонки:
- album_id, name из таблицы album
- band_id, name из таблицы band
Также добавьте в этот запрос ещё одну колонку, которая:
- принимает значение 1 для тех альбомов, название которых совпадает с названием музыкальной группы, которая выпустила этот альбом.
- иначе 0.
*/
    SELECT a.album_id, a.name,
	       b.band_id, b.name,
		   CASE WHEN a.name = b.name THEN 1 
		        ELSE 0 
		   END as n_flag
      FROM album as a
INNER JOIN band as b
        ON a.band_id = b.band_id

-- Упражнение 11, Шаг 2
/*
На основе запроса, который Вы написали на предыдущем шаге, посчитайте количество альбомов, 
названия которых совпадают с названием музыкальной группы, выпустившей этот альбом.
*/
SELECT COUNT(*)
  FROM (
	SELECT a.album_id, a.name,
	       b.band_id, b.name,
		   CASE WHEN a.name = b.name THEN 1 
		        ELSE 0 
		   END as n_flag
      FROM album as a
INNER JOIN band as b
        ON a.band_id = b.band_id
		) as table_1
 WHERE table_1.n_flag = 1

-- или с подзапросом
SELECT table_1.n_flag, COUNT(*)
  FROM (
		SELECT a.album_id, a.name,
		       b.band_id, b.name,
			   CASE WHEN a.name = b.name THEN 1 
			        ELSE 0 
			   END as n_flag
	      FROM album as a
	INNER JOIN band as b
	        ON a.band_id = b.band_id
		) as table_1
GROUP BY 1		

-- Упражнение 11, Шаг 3
/*
Напишите другой запрос, который выбирает из таблицы album только те альбомы, 
названия которых совпадают с названием любой музыкальной группы (необязательно именно той, которая выпустила этот альбом).
Посчитайте количество таких альбомов. 
Сравните этот результат с количеством альбомов, полученным на шаге 2.
*/

SELECT COUNT(*)
  FROM album
 WHERE name in (
				SELECT name
				  FROM band
 ) 

-- Как можно переписать IN на OUTER JOIN + CASE
SELECT COUNT(*), SUM(band_found_flag), SUM(names_match_flag)
  FROM (
		    SELECT a.*,
		           CASE WHEN b.name IS NOT NULL THEN 1 ELSE 0 END as band_found_flag,
		           CASE WHEN a.name = b2.name THEN 1 ELSE 0 END as names_match_flag
			  FROM album as a
	    INNER JOIN band as b2
			    ON a.band_id = b2.band_id	 
		 LEFT JOIN (
					SELECT DISTINCT name
					  FROM band
                   ) as b
	            ON a.name = b.name
	   ) as table_1
-------------------------------------------------------------------
	SELECT a.*, b.name,
		   CASE WHEN b.name IS NOT NULL THEN 1 ELSE 0 END as band_found_flag
	  FROM album as a
 LEFT JOIN (
			SELECT DISTINCT name
			  FROM band
		   ) as b
		ON a.name = b.name
-----------------------------------
SELECT a.*,
	   CASE WHEN a.name IN (
						   SELECT DISTINCT name
							 FROM band
						   ) THEN 1 ELSE 0 
	   END as band_found_flag
  FROM album as a
  
-- CTE common table expression (WITH)
-- WITH table_1 as (запрос 1), table_2 as (запрос 2) SELECT * FROM table_2
SELECT SUM(album_count), COUNT(*)
  FROM (SELECT band_id, COUNT(*) as album_count
          FROM album as a
	  GROUP BY 1
	   ) as subquery

WITH table_1 as (
	SELECT band_id,
	       COUNT(*) as album_count
	  FROM album as a
	GROUP BY 1  
)
	SELECT SUM(album_count),
		   COUNT(*)
	  FROM table_1

-- Рекурсивные запросы

/*-- Упражнение 7, Шаг 1
SELECT l_1.id, l_1.name
  FROM music_instrument as l_1
 WHERE l_1.id = 1 

-- Упражнение 7, Шаг 2
   SELECT l_1.id, l_1.name,
   		  l_2.id as child_id, l_2.name as child_name
     FROM music_instrument as l_1
LEFT JOIN music_instrument as l_2 ON l_2.parent_id = l_1.id
    WHERE l_1.id = 1

 -- Упражнение 7, Шаг 3
   SELECT l_1.id, l_1.name,
   		  l_2.id as child_id, l_2.name as child_name,
		  l_3.id as grandchild_id, l_3.name as grandchild_name,
		  l_4.id as l4_id, l_4.name as l4_name,
		  l_5.id as l5_id, l_5.name as l5_name
     FROM music_instrument as l_1
LEFT JOIN music_instrument as l_2 ON l_2.parent_id = l_1.id
LEFT JOIN music_instrument as l_3 ON l_3.parent_id = l_2.id
LEFT JOIN music_instrument as l_4 ON l_4.parent_id = l_3.id
LEFT JOIN music_instrument as l_5 ON l_5.parent_id = l_4.id
    WHERE l_1.id = 1  
 ORDER BY l_1.name, child_name, grandchild_name, l_4.name, l_5.name
/**/
   SELECT count(l_1.id) as counter_l_1_id,
   		  count(l_2.id) as counter_l_2_id,
		  count(l_3.id) as counter_l_3_id,
		  count(l_4.id) as counter_l_4_id,
		  count(l_5.id) as counter_l_5_id
     FROM music_instrument as l_1
LEFT JOIN music_instrument as l_2 ON l_2.parent_id = l_1.id
LEFT JOIN music_instrument as l_3 ON l_3.parent_id = l_2.id
LEFT JOIN music_instrument as l_4 ON l_4.parent_id = l_3.id
LEFT JOIN music_instrument as l_5 ON l_5.parent_id = l_4.id
    WHERE l_1.id = 1  
*/

WITH RECURSIVE recursive_table AS (

SELECT l_1.parent_id, cast(null as character varying) as parent_name,
	   coalesce (l_1.name,'') as chained_name,
	   l_1.id, l_1.name, 1 as depth -- глубина рекурсии
  FROM music_instrument as l_1
 WHERE l_1.id = 1 
 
UNION ALL

   SELECT recursive_alias.id as parent_id, recursive_alias.name as parent_name,
   		  recursive_alias.chained_name || '->' || coalesce(l_next.name,'') as chained_name,
		  l_next.id, l_next.name, recursive_alias.depth + 1 as depth
     FROM recursive_table as recursive_alias -- те результаты которые были получены на предыдущем шаге
LEFT JOIN music_instrument as l_next ON l_next.parent_id = recursive_alias.id
    WHERE depth <= 100
	  AND l_next.id IS NOT NULL
) SELECT * FROM recursive_table ORDER BY depth, parent_name, name

-- Оконные функции (Отображение как детальных так и огрегированных данных)
-- SUM(колонка) OVER() - суммирование по всем строкам
-- SUM(колонка) OVER(PARTITION BY(аналог GROUP BY) колонка)
-- OVER (ORDER BY sales DESC
--       ROWS BETWEEN UNBOUNDED PRECEDING
--                AND CURRENT ROW)
--       ROWS BETWEEN 3 PRECEDING
--                AND 3 FOLLOWING)
SELECT SUM(n_albums) as total 
  FROM band_extended
 WHERE band_id IN (303, 93, 192)
-- результат 42

SELECT band_id, name, year, n_albums
  FROM band_extended
 WHERE band_id IN (303, 93, 192)
-- возвращает 3 строки

SELECT d.band_id, d.name, d.year, d.n_albums,
       a.total, d.n_albums * 100.00 / a.total as prc_albums
  FROM band_extended as d
CROSS JOIN (
			SELECT SUM(n_albums) as total 
			  FROM band_extended
			 WHERE band_id IN (303, 93, 192)
           ) as a
 WHERE d.band_id IN (303, 93, 192)

-- C помощью оконной функции
SELECT d.band_id, d.name, d.year, d.n_albums,
	   d.n_albums * 100.0 / SUM(d.n_albums) OVER() as pct_albm
  FROM band_extended as d
 WHERE d.band_id IN (303, 93, 192)

-- Упражнение 12, Шаг 1 подготовительный

CREATE TABLE album_sales (
album_id INTEGER, name VARCHAR, band_id INTEGER, year SMALLINT, total_sales NUMERIC
);
INSERT INTO album_sales
SELECT album_id, name, band_id, year,
100000/((2015-coalesce(year,1900)) * (2015-coalesce(year,1900)))* character_length(name) as total_sales
FROM album WHERE year<2015
;

-- Упражнение 12, Шаг 2
/*
Используя данные таблицы ALBUM_SALES, найдите суммы продаж альбомов (колонка total_sales) отдельно для каждого календарного года. 
Оконные функции на этом шаге пока не понадобятся.
Отсортируйте данные таким образом, чтобы сверху списка оказались года с наибольшими суммами продаж.
*/

SELECT year, SUM(total_sales)
  FROM album_sales
GROUP BY year
ORDER BY 2 desc

-- Упражнение 12, Шаг 3
/*
Возьмите запрос, написанный на предыдущем шаге, и на его основе напишите запрос, 
который для каждого года посчитает не только сумму продаж, 
но и какой процент эти продажи составляют от общей суммы продаж за все года.
*/

SELECT year, sales, 
       sales * 100.00 / SUM(sales) OVER() as percentage
  FROM (
		SELECT year, SUM(total_sales) as sales
		  FROM album_sales
	  GROUP BY year
       ) as table_1
ORDER BY 2 desc
SELECT *
FROM album_sales

-- Упражнение 13, Шаг 1
/*
Этот шаг подготовительный. 
Пожалуйста запустите приведённые ниже запросы, чтобы создать таблицу ALBUM_PERCENTAGES и заполнить её данными.
Мы возьмём альбомы групп Metallica (band_id=93), Queen (band_id=192) и Rosette (band_id=1811) с помощью условия band_id IN (93,192,1811). 
Получим 35 альбомов. И вычислим проценты - сколько процентов составляет каждая из этих продаж от общей суммы продаж этих 35-ти альбомов.
*/
CREATE TABLE album_percentages (
album_name varchar, sales numeric, percentage numeric
);
insert into album_percentages
select album_name, sales, sales*100.00/sum(sales) over() as percentage from (
select a.name as album_name, sum(a.total_sales) as sales from album_sales as a
where band_id in (93,192,1811) group by 1
) as t ;

-- Упражнение 13, Шаг 2
/*
На основе таблицы ALBUM_PERCENTAGES вычислите кумулятивную сумму для колонки percentage. 
При вычислении кумулятивной суммы отсортируйте данные так, 
чтобы первыми оказались альбомы с наибольшими продажами. Назовите новую колонку cumulative_percentage.
Сам результат запроса тоже отсортируйте так, чтобы первыми оказались альбомы с наибольшими продажами.
*/
SELECT album_name, sales, percentage,
       SUM(percentage) OVER (ORDER BY sales DESC
	                         ROWS BETWEEN UNBOUNDED PRECEDING
							          AND CURRENT ROW
						    ) as cumulative_percentage
  FROM album_percentages
ORDER BY sales DESC

-- Упражнение 13, Шаг 3
/*
Возьмите запрос, который Вы написали на предыдущем шаге, и добавьте в него дополнительную колонку category, 
которая будет вычисляться по следующему алгоритму:
- если колонка cumulative_percentage принимает значения от 0 до 80 включительно, то колонка category равна текстовой константе 'A'
- если колонка cumulative_percentage принимает значения от 80 до 95 включительно, то колонка category равна текстовой константе 'B'
- если колонка cumulative_percentage принимает значения от 95 до 100 включительно, то колонка category равна текстовой константе 'С' Подсказка: используйте подзапрос и CASE.
Это будет тот финальный результат ABC-анализа, который мы должны были получить. 
*/
SELECT album_name, sales, percentage, cumulative_percentage,
       CASE WHEN cumulative_percentage BETWEEN  0 AND  80 THEN 'A'
	        WHEN cumulative_percentage BETWEEN 80 AND  95 THEN 'B'
			WHEN cumulative_percentage BETWEEN 95 AND 100 THEN 'C'
			ELSE 'UNKNOWN'
	   END as category
  FROM (
		SELECT album_name, sales, percentage,
		       SUM(percentage) OVER (ORDER BY sales DESC
			                         ROWS BETWEEN UNBOUNDED PRECEDING
									          AND CURRENT ROW
								    ) as cumulative_percentage
		  FROM album_percentages
        ) as subquery
ORDER BY sales DESC

/*
LAG(kolonka_1,1) OVER(ORDER BY kolonka_2) - шаг назад на 1 строка можно указать любое количество
LEAD(kolonka_1,1) OVER(ORDER BY kolonka_2) - шаг вперед
*/
-- Упражнение 14, Шаг 1
/*
Этот шаг подготовительный. Пожалуйста запустите приведённые ниже запросы, чтобы создать таблицу WEATHER и заполнить её данными.
*/
create table weather (the_date date, weather_type varchar);
insert into weather values(date'2023-01-01', 'Солнечно');
insert into weather values(date'2023-01-02', 'Снег');
insert into weather values(date'2023-01-03', 'Солнечно');
insert into weather values(date'2023-01-04', 'Солнечно');
insert into weather values(date'2023-01-05', 'Солнечно');
insert into weather values(date'2023-01-06', 'Облачно');
insert into weather values(date'2023-01-07', 'Солнечно');
insert into weather values(date'2023-01-08', 'Солнечно');
insert into weather values(date'2023-01-09', 'Снег');
insert into weather values(date'2023-01-10', 'Снег');
insert into weather values(date'2023-01-11', 'Снег');
insert into weather values(date'2023-01-12', 'Снег');

-- Упражнение 14, Шаг 2
/*
Напишите запрос SELECT к таблице WEATHER, в котором для каждого дня выведите в результат запроса погоду в этот день, 
а также погоду, которая была в предыдущий день.
Отсортируйте результат по дням.
*/

SELECT the_date, weather_type,
       LAG(weather_type,1) OVER(ORDER BY the_date) as previous_weather_type
  FROM weather
ORDER BY the_date

-- Упражнение 14, Шаг 3
/*
Возьмите запрос, который Вы написали на предыдущем шаге, и добавьте в него дополнительную колонку difference, 
которая будет вычисляться по следующему алгоритму:
- если погода в текущий день и предыдущий день отличается, то 1
- если погода в текущий день и предыдущий день совпадает, то 0 - если погода в предыдущий день неизвестна, то 0
Такая колонка по сути позволит увидеть дни, когда был переход от одного типа погоды к другому.
Подсказка: используйте подзапрос и CASE.
*/

SELECT the_date, weather_type, previous_weather_type,
       CASE WHEN weather_type <> previous_weather_type THEN 1 ELSE 0 END as difference 
  FROM (
		SELECT the_date, weather_type,
		       LAG(weather_type,1) OVER(ORDER BY the_date) as previous_weather_type
		  FROM weather
       ) as tab1
ORDER BY the_date

-- Упражнение 14, Шаг 4
/*
А теперь нестандартный шаг - просуммируйте полученную колонку difference, используя кумулятивную сумму. 
То есть, для каждой строки найдите сумму всех предыдущих значений колонки difference, 
плюс значение для текущей строки. При вычислениях отсортируйте данные по колонке the_date. 
Назовите новую колонку cumulative.
Подсказка: используйте ещё один подзапрос. Получится “матрёшка” из нескольких сложенных запросов.

*/
SELECT the_date, weather_type, previous_weather_type, difference,
       SUM(difference) OVER (ORDER BY the_date
	                         ROWS BETWEEN UNBOUNDED PRECEDING
									  AND CURRENT ROW) as cumulative
  FROM (
		SELECT the_date, weather_type, previous_weather_type,
		       CASE WHEN weather_type <> previous_weather_type THEN 1 ELSE 0 END as difference 
		  FROM (
				SELECT the_date, weather_type,
				       LAG(weather_type,1) OVER(ORDER BY the_date) as previous_weather_type
				  FROM weather
		       ) as tab1
        ) as tab2
ORDER BY the_date

-- Упражнение 14, Шаг 5
/*
На предыдущем шаге мы с Вами нашли 5 периодов времени, когда погода была постоянна. 
Используя запрос с предыдущего шага, напишите запрос, который будет возвращать 5 строк - по 1 строке для каждого периода времени, 
когда погода была постоянна. Для каждого такого периода посчитайте количество дней.
Назовите колонку с количеством дней number_of_days. Отсортируйте данные по колонке cumulative (по номеру временного периода).
Подсказка: используйте подзапрос и GROUP BY.
*/
SELECT cumulative, weather_type, COUNT(*) as number_of_day
  FROM (
		SELECT the_date, weather_type, previous_weather_type, difference,
		       SUM(difference) OVER (ORDER BY the_date
			                         ROWS BETWEEN UNBOUNDED PRECEDING
											  AND CURRENT ROW) as cumulative
		  FROM (
				SELECT the_date, weather_type, previous_weather_type,
				       CASE WHEN weather_type <> previous_weather_type THEN 1 ELSE 0 END as difference 
				  FROM (
						SELECT the_date, weather_type,
						       LAG(weather_type,1) OVER(ORDER BY the_date) as previous_weather_type
						  FROM weather
				       ) as tab1
		        ) as tab2
		) as tab3 
GROUP BY 1, 2
ORDER BY 1

-- Упражнение 14, Шаг 6
/*
И наконец последний шаг - с помощью условия WHERE отберите только периоды, 
когда было солнечно. И далее найдите максимум колонки number_of_days.
Вы получите 3 - максимальное количество подряд идущих солнечных дней.
*/
SELECT max(number_of_day)
  FROM (
		SELECT cumulative, weather_type, COUNT(*) as number_of_day
		  FROM (
				SELECT the_date, weather_type, previous_weather_type, difference,
				       SUM(difference) OVER (ORDER BY the_date
					                         ROWS BETWEEN UNBOUNDED PRECEDING
													  AND CURRENT ROW) as cumulative
				  FROM (
						SELECT the_date, weather_type, previous_weather_type,
						       CASE WHEN weather_type <> previous_weather_type THEN 1 ELSE 0 END as difference 
						  FROM (
								SELECT the_date, weather_type,
								       LAG(weather_type,1) OVER(ORDER BY the_date) as previous_weather_type
								  FROM weather
						       ) as tab1
				        ) as tab2
				) as tab3
		WHERE weather_type = 'Солнечно'
		GROUP BY 1,2
		) as tab4

-- Нумерация и ранжирование
-- ROW_NUMBER() OVER(ORDER BY total_sales) - нумерация (1,2,3,4,5)
-- RANK()       OVER(ORDER BY total_sales) - например с одинаковым album_id для 2 строк (1,2,3,3,5)
-- DENSE_RANK() OVER(ORDER BY total_sales) - -//- (1,2,3,3,4)

-- Упражнение 15, Шаг 1
/*
Напишите запрос к таблице ALBUM, чтобы вывести все альбомы музыкальных групп Metallica (band_id=93) и Queen (band_id=192). 
Отсортируйте данные сначала по номеру музыкальной группы (band_id), а внутри каждой группы - по году выпуска альбома.
Добавьте в запрос дополнительную колонку album_num, в которой выведите порядковый номер выхода альбома, если упорядочить их по годам выпуска. 
Такой порядковый номер должен вычисляться отдельно для каждой музыкальной группы.
Если в какой-то год вышли два альбома или больше, то дайте таким альбомам разные порядковые номера - не важно, какой из них будет первым, а какой вторым.
*/
SELECT a.*,
	   ROW_NUMBER() OVER(PARTITION BY band_id 
	                     ORDER BY year) as album_num
 FROM album as a
 WHERE band_id IN (93,192)
ORDER BY band_id, year

-- Упражнение 15, Шаг 2
/*
Далее для каждой из этих двух музыкальных групп выведите только первые три альбома. 
Для этого используйте колонку album_num, которую Вы вычислили на предыдущем шаге.
В результате запроса альбомы Sheer Heart Attack и Queen II могут идти в любом порядке - либо так, как показано в указанной ниже таблице, 
либо в обратном порядке. Потому что в нашей задаче мы считаем, что порядок сортировки этих двух альбомов может быть любым.
В итоге должно получиться шесть альбомов - три для одной музыкальной группы, и три для другой.
*/

SELECT *
  FROM (
		SELECT a.*,
			   ROW_NUMBER() OVER(PARTITION BY band_id 
			                     ORDER BY year) as album_num
		 FROM album as a
		 WHERE band_id IN (93,192)
       ) as tab1
 WHERE album_num <= 3	  
ORDER BY band_id, year

