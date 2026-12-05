-- Лабораторная работа номер 3
-- 1.1
SELECT id, number, start_date, finish_date
FROM cases
ORDER BY start_date DESC, number ASC;

-- 1.2
-- завершенные дела с штрафом
SELECT id, number, finish_date, amount_of_penalty
FROM cases
WHERE finish_date IS NOT NULL
  AND amount_of_penalty > 0;

-- адвокаты со стажем более 10 лет
SELECT id, last_name, first_name, work_experience
FROM lawyers
WHERE work_experience > 10
ORDER BY work_experience DESC;

-- 1.3
-- общая статистика по делам
SELECT 
    COUNT(*) AS total_cases,
    COUNT(finish_date) AS finished_cases,
    MIN(start_date) AS first_case,
    MAX(start_date) AS last_case,
    SUM(ISNULL(amount_of_penalty, 0)) AS total_penalties
FROM cases;

-- сколько дел у каждого адвоката
SELECT 
    lc.lawyer_id,
    COUNT(*) AS cases_count
FROM lawyers_cases lc
GROUP BY lc.lawyer_id
ORDER BY cases_count DESC;

-- 1.4
-- rollup по типу дела и клиенту
SELECT
    type_of_sentence,
    customer_id,
    COUNT(*) AS cases_count,
    SUM(ISNULL(amount_of_penalty,0)) AS total_penalty
FROM cases
GROUP BY ROLLUP (type_of_sentence, customer_id);

-- cube по типу дела и клиенту
SELECT
    type_of_sentence,
    customer_id,
    COUNT(*) AS cases_count,
    SUM(ISNULL(amount_of_penalty,0)) AS total_penalty
FROM cases
GROUP BY CUBE (type_of_sentence, customer_id);

-- 1.5
-- информация о клиентах не из Москвы
SELECT id, last_name, first_name, address
FROM customers
WHERE address NOT LIKE N'%Москва%' AND address IS NOT NULL;

-- 2.1
-- классическое соединение cases и customers
SELECT
	c.number, c.start_date, c.result, 
    cu.last_name + N' ' + cu.first_name AS customer_name
FROM cases c, customers cu
WHERE c.customer_id = cu.id;

-- классическое соединение lawyers и lawyers_cases
SELECT
    lc.case_id, 
    l.last_name + N' ' + l.first_name AS lawyer_name
FROM lawyers_cases lc, lawyers l
WHERE lc.lawyer_id = l.id;

-- 2.2
-- JOIN cases и customers
SELECT
	c.number, c.start_date, c.result, 
    cu.last_name + N' ' + cu.first_name AS customer_name
FROM cases c
INNER JOIN customers cu ON c.customer_id = cu.id;

-- JOIN lawyers и lawyers_cases
SELECT
	lc.case_id, 
    l.last_name + N' ' + l.first_name AS lawyer_name
FROM lawyers_cases lc
INNER JOIN lawyers l ON lc.lawyer_id = l.id;

-- 2.3
-- LEFT JOIN customers и cases, будут даже клиенты без дел
SELECT
	cu.last_name + N' ' + cu.first_name AS customer_name,
    c.number AS case_number
FROM customers cu
LEFT JOIN cases c ON cu.id = c.customer_id;

-- LEFT JOIN customers и cases, клиенты без дел
SELECT
	cu.last_name + N' ' + cu.first_name AS customer_name,
    cu.phone_number
FROM customers cu
LEFT JOIN cases c ON cu.id = c.customer_id
WHERE c.id IS NULL;

-- 2.4
-- RIGHT JOIN customers и cases, все дела, даже если нет клиента (сбой)
SELECT
	cu.last_name + N' ' + cu.first_name AS customer_name,
    c.number AS case_number,
    c.start_date
FROM customers cu
RIGHT JOIN cases c ON cu.id = c.customer_id;

-- RIGHT JOIN lawyers и lawyers_cases и cases, адвокаты и их дела, даже если дела нет
SELECT
	c.number AS case_number,
    l.last_name + N' ' + l.first_name AS lawyer_name
FROM lawyers l
RIGHT JOIN lawyers_cases lc ON l.id = lc.lawyer_id
RIGHT JOIN cases c ON lc.case_id = c.id;

-- 2.5
-- клиент, количество его дел, общий штраф
SELECT
	cu.last_name + N' ' + cu.first_name AS customer_name,
    COUNT(c.id) AS total_cases,
    SUM(ISNULL(c.amount_of_penalty, 0)) AS total_penalty
FROM customers cu
LEFT JOIN cases c ON cu.id = c.customer_id
GROUP BY cu.id, cu.last_name, cu.first_name;

-- сколько специализаций у адвоката и сколько дел он ведет
SELECT
	l.last_name + N' ' + l.first_name AS lawyer_name,
    COUNT(DISTINCT ls.specialization_id) AS specializations_count,
    COUNT(DISTINCT lc.case_id) AS cases_count
FROM lawyers l
LEFT JOIN lawyers_specializations ls ON l.id = ls.lawyer_id
LEFT JOIN lawyers_cases lc ON l.id = lc.lawyer_id
GROUP BY l.id, l.last_name, l.first_name;

-- 2.6
-- клиенты, у которых более 1-го дела
SELECT
	cu.last_name + N' ' + cu.first_name AS customer_name,
    COUNT(c.id) AS total_cases
FROM customers cu
JOIN cases c ON cu.id = c.customer_id
GROUP BY cu.id, cu.last_name, cu.first_name
HAVING COUNT(c.id) >= 2;

-- специализации, у которых общий стаж всех адвокатов с ней более 30 лет
SELECT
	s.name AS specialization,
    SUM(l.work_experience) AS total_experience
FROM specializations s
JOIN lawyers_specializations ls ON s.id = ls.specialization_id
JOIN lawyers l ON ls.lawyer_id = l.id
GROUP BY s.id, s.name
HAVING SUM(l.work_experience) > 30;

-- 2.7
-- клиенты, у которых хотя бы одно дело со штрафом
SELECT last_name, first_name, phone_number
FROM customers
WHERE id IN (
    SELECT customer_id 
    FROM cases 
    WHERE amount_of_penalty > 0
);

-- адвокаты, которые ведут хотя бы одно незавершенное дело
SELECT l.last_name, l.first_name
FROM lawyers l
WHERE EXISTS (
    SELECT 1 
    FROM lawyers_cases lc
    JOIN cases c ON c.id = lc.case_id
    WHERE lc.lawyer_id = l.id AND c.finish_date IS NULL
);