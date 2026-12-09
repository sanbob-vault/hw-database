-- Упражнение 1

--     По таблице clients из прошлого задания подсчитайте: а) общее количество записей (клиентов), б) количество клиентов старше 1990 года, в) количество клиентов с именем Thomas, Barbara, Willie (по каждому из имен);

SELECT COUNT(*) AS `cnt`
FROM `clients`;

/*
+-----+
| cnt |
+-----+
| 384 |
+-----+
*/

SELECT COUNT(*)
FROM `clients`
WHERE YEAR(`dbirth`) < 1990;

/*
+----------+
| COUNT(*) |
+----------+
|      338 |
+----------+
*/

SELECT `name`, COUNT(*) as `cnt`
FROM `clients`
WHERE LOWER(`name`) IN ('thomas', 'barbara', 'willie')
GROUP BY `name`
ORDER BY `cnt` DESC;

/*
+---------+-----+
| name    | cnt |
+---------+-----+
| Thomas  |   5 |
| Barbara |   2 |
| Willie  |   1 |
+---------+-----+
*/

--     Подсчитайте сколько клиентов а) по каждому году рождения, б) по году рождения среди мужчин и женщин;

select year(`dbirth`) `year`, count(*) as `cnt`
from `clients`
group by `year`;

/*
+------+-----+
| year | cnt |
+------+-----+
| 1937 |   7 |
| 1967 |  12 |
| 1943 |   5 |
| 1996 |  10 |
| 1964 |   5 |
| 1945 |   5 |
| 1986 |   7 |
| 1976 |   5 |
| 1969 |   4 |
| 1979 |   7 |
| 1936 |   6 |
| 1962 |   5 |
| 1966 |   4 |
| 1972 |  12 |
| 1989 |   6 |
| 1947 |   6 |
| 1987 |   3 |
| 1951 |   8 |
| 1950 |   3 |
| 1956 |   5 |
| 1935 |   9 |
| 1954 |   5 |
| 1939 |   5 |
| 1995 |   2 |
| 1960 |   2 |
| 1932 |   6 |
| 1958 |   5 |
| 1955 |  10 |
| 1997 |   6 |
| 1974 |   5 |
| 1985 |   7 |
| 1968 |  10 |
| 1998 |   5 |
| 1963 |   6 |
| 1973 |   9 |
| 1999 |   4 |
| 1957 |   6 |
| 1982 |   9 |
| 1941 |   7 |
| 1992 |   5 |
| 1930 |   6 |
| 1971 |   5 |
| 1948 |   4 |
| 1983 |   4 |
| 1988 |   6 |
| 1978 |   4 |
| 1940 |   4 |
| 1993 |   6 |
| 1975 |   5 |
| 1991 |   4 |
| 1959 |   4 |
| 1942 |   5 |
| 1949 |   7 |
| 1933 |   4 |
| 1965 |  10 |
| 1981 |   8 |
| 1980 |   3 |
| 1934 |   5 |
| 1938 |   3 |
| 1984 |   4 |
| 1977 |   5 |
| 1990 |   2 |
| 1961 |   7 |
| 1931 |   1 |
| 1944 |   3 |
| 1970 |   6 |
| 1953 |   4 |
| 1952 |   5 |
| 1994 |   2 |
+------+-----+
*/

select year(`dbirth`) `year`,
    sum(`gender` = 'M') `m_cnt`,
    sum(`gender` = 'F') `f_cnt`
from `clients`
group by `year`;

/*
+------+-------+-------+
| year | m_cnt | f_cnt |
+------+-------+-------+
| 1937 |     4 |     3 |
| 1967 |     7 |     5 |
| 1943 |     4 |     1 |
| 1996 |     7 |     3 |
| 1964 |     5 |     0 |
| 1945 |     2 |     3 |
| 1986 |     5 |     2 |
| 1976 |     1 |     4 |
| 1969 |     2 |     2 |
| 1979 |     5 |     2 |
| 1936 |     4 |     2 |
| 1962 |     2 |     3 |
| 1966 |     2 |     2 |
| 1972 |     5 |     7 |
| 1989 |     2 |     4 |
| 1947 |     2 |     4 |
| 1987 |     2 |     1 |
| 1951 |     4 |     4 |
| 1950 |     2 |     1 |
| 1956 |     2 |     3 |
| 1935 |     3 |     6 |
| 1954 |     3 |     2 |
| 1939 |     0 |     5 |
| 1995 |     0 |     2 |
| 1960 |     1 |     1 |
| 1932 |     3 |     3 |
| 1958 |     3 |     2 |
| 1955 |     6 |     4 |
| 1997 |     4 |     2 |
| 1974 |     3 |     2 |
| 1985 |     4 |     3 |
| 1968 |     4 |     6 |
| 1998 |     2 |     3 |
| 1963 |     5 |     1 |
| 1973 |     5 |     4 |
| 1999 |     1 |     3 |
| 1957 |     2 |     4 |
| 1982 |     4 |     5 |
| 1941 |     3 |     4 |
| 1992 |     4 |     1 |
| 1930 |     5 |     1 |
| 1971 |     2 |     3 |
| 1948 |     2 |     2 |
| 1983 |     3 |     1 |
| 1988 |     4 |     2 |
| 1978 |     2 |     2 |
| 1940 |     3 |     1 |
| 1993 |     5 |     1 |
| 1975 |     1 |     4 |
| 1991 |     1 |     3 |
| 1959 |     1 |     3 |
| 1942 |     3 |     2 |
| 1949 |     6 |     1 |
| 1933 |     2 |     2 |
| 1965 |     5 |     5 |
| 1981 |     4 |     4 |
| 1980 |     2 |     1 |
| 1934 |     3 |     2 |
| 1938 |     2 |     1 |
| 1984 |     4 |     0 |
| 1977 |     3 |     2 |
| 1990 |     0 |     2 |
| 1961 |     7 |     0 |
| 1931 |     1 |     0 |
| 1944 |     3 |     0 |
| 1970 |     3 |     3 |
| 1953 |     2 |     2 |
| 1952 |     3 |     2 |
| 1994 |     1 |     1 |
+------+-------+-------+
*/

--     Подсчитайте количество клиентов рожденных по разным месяцам (например, в январе - 15, в феврале - 4, и т.д.);

select month(`dbirth`) `month`, count(*) `cnt`
from `clients`
group by `month`;

/*
+-------+-----+
| month | cnt |
+-------+-----+
|     1 |  34 |
|    11 |  31 |
|     8 |  36 |
|     3 |  34 |
|     2 |  29 |
|     7 |  39 |
|    10 |  26 |
|     4 |  36 |
|     9 |  27 |
|     6 |  27 |
|    12 |  26 |
|     5 |  39 |
+-------+-----+
*/

--     Определите: а) средний возраст по всем клиентам, б) минимальный возраст, в) максимальный возраст;

select
    max(timestampdiff(YEAR, `dbirth`, now())) `max_age`,
    min(timestampdiff(YEAR, `dbirth`, now())) `min_age`,
    avg(timestampdiff(YEAR, `dbirth`, now())) `avg_age`
from `clients`;

/*
+---------+---------+---------+
| max_age | min_age | avg_age |
+---------+---------+---------+
|      96 |      27 | 61.0313 |
+---------+---------+---------+
*/

--     Перечислите уникальные имена клиентов, рожденных в соответствующие периоды: 1960-1969, 1970-1979, 1980-1989, 1990-1999;

select 
    concat(left(`dbirth`, 3), '0-', left(`dbirth`, 3), '9') `period`,
    json_arrayagg(json_object('name', `name`, 'lastname', `lastname`)) `names`
from `clients`
where year(`dbirth`) between 1960 and 1999
group by `period`
order by `period`;

/*
+-----------+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| period    | names                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
+-----------+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 1960-1969 | [{"name": "Barbara", "lastname": "Stolz"}, {"name": "Jeffrey", "lastname": "Vaughn"}, {"name": "Kristel", "lastname": "Aeg"}, {"name": "Enid", "lastname": "Gilbert"}, {"name": "Terry", "lastname": "Rasmussen"}, {"name": "Joseph", "lastname": "Oliveros"}, {"name": "Jeff", "lastname": "Ryan"}, {"name": "Sten", "lastname": "Hobe"}, {"name": "Joseph", "lastname": "Ramos"}, {"name": "Arthur", "lastname": "Williams"}, {"name": "David", "lastname": "Pearce"}, {"name": "Linda", "lastname": "Perez"}, {"name": "Kurt", "lastname": "Kamichoff"}, {"name": "Bryan", "lastname": "Demarco"}, {"name": "Amy", "lastname": "Majors"}, {"name": "Douglas", "lastname": "Williams"}, {"name": "Susan", "lastname": "Morgan"}, {"name": "Ahti", "lastname": "Udu"}, {"name": "Francine", "lastname": "H. Dundas"}, {"name": "Carrie", "lastname": "Bryan"}, {"name": "Kevin", "lastname": "Grant"}, {"name": "Lewis", "lastname": "Liptak"}, {"name": "Thomas", "lastname": "Abbott"}, {"name": "Linda", "lastname": "Carbajal"}, {"name": "Donna", "lastname": "Couch"}, {"name": "Amos", "lastname": "Bowes"}, {"name": "John", "lastname": "Foster"}, {"name": "Irene", "lastname": "Schreiber"}, {"name": "Kenneth", "lastname": "Williams"}, {"name": "Beverly", "lastname": "Escobar"}, {"name": "Steven", "lastname": "Katz"}, {"name": "Ruth", "lastname": "Roberts"}, {"name": "Betty", "lastname": "Myers"}, {"name": "Kevin", "lastname": "Whited"}, {"name": "Jeffrey", "lastname": "Sharp"}, {"name": "Clark", "lastname": "Bickerson"}, {"name": "John", "lastname": "Foster"}, {"name": "Michelle", "lastname": "Noonan"}, {"name": "Sirje", "lastname": "Sepp"}, {"name": "Juri", "lastname": "Ratsepp"}, {"name": "Elizabeth", "lastname": "Cole"}, {"name": "John", "lastname": "Edwards"}, {"name": "Jim", "lastname": "Martin"}, {"name": "Alan", "lastname": "Hudson"}, {"name": "Christopher", "lastname": "Polzin"}, {"name": "Alec", "lastname": "Dunbar"}, {"name": "Ethel", "lastname": "Sexton"}, {"name": "Sharon", "lastname": "Pineda"}, {"name": "Ronald", "lastname": "Rouse"}, {"name": "Nicholas", "lastname": "Cagle"}, {"name": "Kenneth", "lastname": "Credle"}, {"name": "Kurt", "lastname": "Decker"}, {"name": "David", "lastname": "Hare"}, {"name": "Clinton", "lastname": "Soto"}, {"name": "Olive", "lastname": "Arsenault"}, {"name": "Kevin", "lastname": "Wishart"}, {"name": "Bennie", "lastname": "Evans"}, {"name": "Michael", "lastname": "Hayden"}, {"name": "Elidia", "lastname": "Bode"}, {"name": "Cheryl", "lastname": "Gaymon"}, {"name": "Walter", "lastname": "Thompson"}, {"name": "Loretta", "lastname": "Alvarez"}, {"name": "Jonas", "lastname": "Green"}, {"name": "Rosemary", "lastname": "Richards"}, {"name": "Phyllis", "lastname": "Todd"}] |
| 1970-1979 | [{"name": "Siret", "lastname": "Roos"}, {"name": "Eddie", "lastname": "Mangual"}, {"name": "Ester", "lastname": "Kaup"}, {"name": "Corinna", "lastname": "Beltran"}, {"name": "Dianne", "lastname": "Wong"}, {"name": "Robert", "lastname": "Miller"}, {"name": "Christine", "lastname": "Poundsworth"}, {"name": "Karen", "lastname": "Coles"}, {"name": "Robert", "lastname": "H. Miller"}, {"name": "Peep", "lastname": "Miina"}, {"name": "Christopher", "lastname": "Huff"}, {"name": "Clarissa", "lastname": "Christiansen"}, {"name": "Patrick", "lastname": "Angell"}, {"name": "Marcus", "lastname": "Eoff"}, {"name": "Kaarel", "lastname": "Varrik"}, {"name": "Kaja", "lastname": "Jalakas"}, {"name": "Rick", "lastname": "Fogerty"}, {"name": "Tom", "lastname": "Brown"}, {"name": "Michael", "lastname": "Hayden"}, {"name": "Jeffrey", "lastname": "Jones"}, {"name": "Brandon", "lastname": "Cutter"}, {"name": "Janet", "lastname": "Donegan"}, {"name": "Erica", "lastname": "Marshall"}, {"name": "Mari", "lastname": "Roomet"}, {"name": "Terry", "lastname": "Gross"}, {"name": "Priit", "lastname": "Tali"}, {"name": "Nicholas", "lastname": "Trejo"}, {"name": "Janice", "lastname": "Reynolds"}, {"name": "Nancy", "lastname": "Garcia"}, {"name": "Allison", "lastname": "Mcewen"}, {"name": "Tara", "lastname": "Applewhite"}, {"name": "Ricky", "lastname": "Penman"}, {"name": "Shirley", "lastname": "Miller"}, {"name": "Carol", "lastname": "Wood"}, {"name": "Jeffrey", "lastname": "Jones"}, {"name": "Krista", "lastname": "Orcutt"}, {"name": "Jessica", "lastname": "Aten"}, {"name": "Austin", "lastname": "Stone"}, {"name": "Cora", "lastname": "Soto"}, {"name": "Mart", "lastname": "Sepik"}, {"name": "Whitney", "lastname": "Johnson"}, {"name": "Kellie", "lastname": "Witherspoon"}, {"name": "Ethel", "lastname": "Blaylock"}, {"name": "Jesus", "lastname": "Farrington"}, {"name": "Lawrence", "lastname": "Friedrich"}, {"name": "Dennis", "lastname": "Waxman"}, {"name": "Ruby", "lastname": "Smith"}, {"name": "Maria", "lastname": "Silva"}, {"name": "Jan", "lastname": "Jones"}, {"name": "Scott", "lastname": "Palen"}, {"name": "Daniel", "lastname": "Sandy"}, {"name": "Devin", "lastname": "Lear"}, {"name": "Anne", "lastname": "Boyd"}, {"name": "Randy", "lastname": "Pruitt"}, {"name": "Janet", "lastname": "Silberstein"}, {"name": "Jennifer", "lastname": "Brown"}, {"name": "Jean", "lastname": "Rose"}, {"name": "Micheal", "lastname": "Chadwick"}, {"name": "Kati", "lastname": "Vimb"}, {"name": "Tammy", "lastname": "Baker"}, {"name": "Charles", "lastname": "Bingham"}, {"name": "Kelly", "lastname": "Sousa"}, {"name": "Inge", "lastname": "Aru"}] |
| 1980-1989 | [{"name": "Mary", "lastname": "G. Brittain"}, {"name": "Willie", "lastname": "Paris"}, {"name": "Ray", "lastname": "Bortz"}, {"name": "Jesus", "lastname": "Gascon"}, {"name": "Cindy", "lastname": "Chow"}, {"name": "Steven", "lastname": "Yarbrough"}, {"name": "Jerry", "lastname": "Olivo"}, {"name": "Alan", "lastname": "Ruley"}, {"name": "Miranda", "lastname": "Bassett"}, {"name": "Rosemary", "lastname": "Vaughn"}, {"name": "Raymond", "lastname": "Kruger"}, {"name": "Chase", "lastname": "Mcnamara"}, {"name": "Beverly", "lastname": "Soares"}, {"name": "Donna", "lastname": "Wallace"}, {"name": "Tom", "lastname": "Brown"}, {"name": "Raymond", "lastname": "Oneal"}, {"name": "Linda", "lastname": "Boston"}, {"name": "Kimberly", "lastname": "Vos"}, {"name": "Carly", "lastname": "Iorio"}, {"name": "Eric", "lastname": "White"}, {"name": "Brandi", "lastname": "Reynolds"}, {"name": "Richard", "lastname": "Card"}, {"name": "Samuel", "lastname": "Mcdonald"}, {"name": "Michael", "lastname": "Hayden"}, {"name": "Zenaida", "lastname": "Jeon"}, {"name": "Sandra", "lastname": "Cotta"}, {"name": "Jodie", "lastname": "Crowley"}, {"name": "Rick", "lastname": "Fogerty"}, {"name": "Arthur", "lastname": "Clayson"}, {"name": "Janet", "lastname": "Stewart"}, {"name": "Richard", "lastname": "Card"}, {"name": "Jennifer", "lastname": "Heath"}, {"name": "Korey", "lastname": "Davis"}, {"name": "Douglas", "lastname": "Williams"}, {"name": "Humberto", "lastname": "Hoosier"}, {"name": "John", "lastname": "Foster"}, {"name": "Charles", "lastname": "Billings"}, {"name": "Stephen", "lastname": "Carter"}, {"name": "Lucile", "lastname": "Sexton"}, {"name": "Steven", "lastname": "Katz"}, {"name": "Arthur", "lastname": "Werner"}, {"name": "Robert", "lastname": "Pelkey"}, {"name": "Lupe", "lastname": "Spicer"}, {"name": "Glenda", "lastname": "Phillips"}, {"name": "Frank", "lastname": "Austin"}, {"name": "Tomasa", "lastname": "Speer"}, {"name": "Dawn", "lastname": "Purvis"}, {"name": "Guillermo", "lastname": "Phillips"}, {"name": "Thomas", "lastname": "Abbott"}, {"name": "Jason", "lastname": "Hadlock"}, {"name": "David", "lastname": "Adam"}, {"name": "Renae", "lastname": "Burns"}, {"name": "Sam", "lastname": "Axtell"}, {"name": "Ronald", "lastname": "Warren"}, {"name": "Irving", "lastname": "Kim"}, {"name": "Joan", "lastname": "Morrison"}, {"name": "Rick", "lastname": "Fogerty"}] |
| 1990-1999 | [{"name": "Lowell", "lastname": "Harrison"}, {"name": "Christian", "lastname": "Reynolds"}, {"name": "Clarice", "lastname": "Longenecker"}, {"name": "Jodie", "lastname": "Tindall"}, {"name": "Penny", "lastname": "Philbrick"}, {"name": "Stephen", "lastname": "Carter"}, {"name": "James", "lastname": "Millen"}, {"name": "Keith", "lastname": "Bennett"}, {"name": "Sherrie", "lastname": "Landry"}, {"name": "Richard", "lastname": "Anderson"}, {"name": "Edward", "lastname": "Bryant"}, {"name": "Betsy", "lastname": "Kelly"}, {"name": "Morgan", "lastname": "Houchens"}, {"name": "Jose", "lastname": "D. Skaggs"}, {"name": "Anthony", "lastname": "Guyette"}, {"name": "Janet", "lastname": "Silberstein"}, {"name": "Connie", "lastname": "Combs"}, {"name": "Richard", "lastname": "Curtis"}, {"name": "Alphonso", "lastname": "Gordon"}, {"name": "Merlin", "lastname": "Owens"}, {"name": "Christine", "lastname": "Poundsworth"}, {"name": "Deborah", "lastname": "Sherman"}, {"name": "Laura", "lastname": "Wood"}, {"name": "Brandy", "lastname": "Walker"}, {"name": "Carl", "lastname": "Dexter"}, {"name": "John", "lastname": "Ohara"}, {"name": "Goldie", "lastname": "Lahr"}, {"name": "Booker", "lastname": "Dunmire"}, {"name": "Robert", "lastname": "Nipper"}, {"name": "Raymond", "lastname": "Cyr"}, {"name": "George", "lastname": "Elmore"}, {"name": "Curtis", "lastname": "Miller"}, {"name": "Elise", "lastname": "Bedgood"}, {"name": "Jeffrey", "lastname": "Jones"}, {"name": "Evelyn", "lastname": "Mcmurry"}, {"name": "Jonathan", "lastname": "J. Conte"}, {"name": "Marie", "lastname": "Doyle"}, {"name": "Peggy", "lastname": "Craig"}, {"name": "Salvatore", "lastname": "Henderson"}, {"name": "Robert", "lastname": "Alexander"}, {"name": "Elsie", "lastname": "Truong"}, {"name": "Rae", "lastname": "Walton"}, {"name": "Reina", "lastname": "Shuffler"}, {"name": "Fred", "lastname": "Martin"}, {"name": "Tom", "lastname": "Brown"}, {"name": "Emily", "lastname": "Jorden"}] |
+-----------+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
*/

--     Перечислите количество женщин и мужчин, рожденных в соответствующие периоды: 1940-1949, 1950-1959, 1960-1969, 1970-1979.

select 
    concat(left(`dbirth`, 3), '0-', left(`dbirth`, 3), '9') `period`,
    sum(`gender` = 'M') `m_cnt`,
    sum(`gender` = 'F') `f_cnt`
from `clients`
where year(`dbirth`) between 1940 and 1979
group by `period`
order by `period`;

/*
+-----------+-------+-------+
| period    | m_cnt | f_cnt |
+-----------+-------+-------+
| 1940-1949 |    28 |    18 |
| 1950-1959 |    28 |    27 |
| 1960-1969 |    40 |    25 |
| 1970-1979 |    30 |    33 |
+-----------+-------+-------+
*/

-- По этому упражнению необходимо в отчете написать SQL-запросы и ответы полученные на них.
-- Упражнение 2

--     Импортируйте дамп БД stats.sql, в нем некая таблица со статистикой;

--     Сделайте подсчет суммы хитов и загрузок: а) по каждому дню, б) по каждой стране, в) по каждому дню по каждой стране;

select `date`, sum(`hits`) `hits`, sum(`loads`) `loads`
from `stats`
group by `date`
order by `date`;

select `country`, sum(`hits`) `hits`, sum(`loads`) `loads`
from `stats`
group by `country`
order by `country`;

select `date`, `country`, sum(`hits`) `hits`, sum(`loads`) `loads`
from `stats`
group by `date`, `country`
order by `date`, `country`;

--     Вычислите среднее значение хитов: а) по дням, б) по странам

select `date`, sum(`hits`) / count(distinct `country`) `avg_hits`
from `stats`
group by `date`
order by `date`;

select `country`, sum(`hits`) / count(distinct `date`) `avg_hits`
from `stats`
group by `country`
order by `country`;


--     Вычислите среднее значение загрузок: а) по дням, б) по странам;

select `date`, sum(`loads`) / count(distinct `country`) `avg_loads`
from `stats`
group by `date`
order by `date`;

select `country`, sum(`loads`) / count(distinct `date`) `avg_loads`
from `stats`
group by `country`
order by `country`;

--     Определите максимальное и минимальное значение загрузок: а) по дням, б) по странам;

select `date`, max(`loads`) `max_loads`, min(`loads`) `min_loads`
from `stats`
group by `date`
order by `date`;

select `country`, max(`loads`) `max_loads`, min(`loads`) `min_loads`
from `stats`
group by `country`
order by `country`;

--     Вычислите по каждому дню конверсию (отношение хитов к загрузкам);

select `date`, sum(`hits`) / sum(`loads`) `conversion`
from `stats`
group by `date`
order by `date`;

--     Найдите день с максимальной конверсией;

select `date`, sum(`hits`) / sum(`loads`) `conversion`
from `stats`
group by `date`
order by `conversion` desc
limit 1;

--     Найдите топ-5 стран с максимальной конверсией;

select `country`, sum(`hits`) / sum(`loads`) `conversion`
from `stats`
group by `country`
order by `conversion` desc
limit 5;

-- В этом упражнении требуется записать в отчет только SQL-запросы.