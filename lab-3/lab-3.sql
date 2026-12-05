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
SELECT c.number, c.start_date, c.result, 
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
SELECT c.number, c.start_date, c.result, 
       cu.last_name + N' ' + cu.first_name AS customer_name
FROM cases c
INNER JOIN customers cu ON c.customer_id = cu.id;

-- JOIN lawyers и lawyers_cases
SELECT lc.case_id, 
       l.last_name + N' ' + l.first_name AS lawyer_name
FROM lawyers_cases lc
INNER JOIN lawyers l ON lc.lawyer_id = l.id;

-- 2.3
-- LEFT JOIN customers и cases, будут даже клиенты без дел
SELECT cu.last_name + N' ' + cu.first_name AS customer_name,
       c.number AS case_number
FROM customers cu
LEFT JOIN cases c ON cu.id = c.customer_id;

-- LEFT JOIN customers и cases, клиенты без дел
SELECT cu.last_name + N' ' + cu.first_name AS customer_name,
       cu.phone_number
FROM customers cu
LEFT JOIN cases c ON cu.id = c.customer_id
WHERE c.id IS NULL;