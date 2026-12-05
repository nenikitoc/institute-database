INSERT INTO customers (first_name, last_name, gender, address, passport_data, phone_number, email) VALUES
(N'Иван', N'Иванов', N'Мужчина', N'г. Москва, ул. Ленина, д. 10', N'4508 123456', N'+79991112233', N'ivanov@email.ru'),
(N'Анна', N'Смирнова', N'Женщина', N'г. Санкт-Петербург, ул. Садовая, д. 5', N'4012 654321', N'+79992223344', N'smirnova@email.ru'),
(N'Петр', N'Петров', N'Мужчина', N'г. Новосибирск, ул. Кирова, д. 15', N'5015 789012', N'+79993334455', N'petrov@email.ru');

INSERT INTO lawyers (first_name, last_name, address, phone_number, work_experience) VALUES
(N'Александр', N'Плевако', N'г. Москва, ул. Тверская, д. 8', N'+79001110011', 15),
(N'Елена', N'Кучерена', N'г. Москва, ул. Новый Арбат, д. 12', N'+79002220022', 8),
(N'Михаил', N'Падва', N'г. Санкт-Петербург, Невский пр., д. 20', N'+79003330033', 22),
(N'Ольга', N'Ковалева', N'г. Москва, ул. Мира, д. 3', N'+79004440044', 3);

INSERT INTO specializations (name) VALUES
(N'Уголовное право'),
(N'Гражданское право'),
(N'Семейное право');

INSERT INTO cases (number, start_date, finish_date, maximum_sentence, imposed_sentence, type_of_sentence, amount_of_penalty, result, customer_id) VALUES
(N'548625', '2025-01-23', '2026-10-01', N'5 лет лишения свободы', N'2 года условно', N'Лишение свободы (условно)', 0.00, N'Успешное решение в пользу клиента', 1),
(N'712625', '2026-09-23', NULL, N'Штраф до 500 000 руб.', NULL, NULL, NULL, NULL, 2),
(N'976625', '2026-10-01', NULL, N'Раздел имущества 50/50', NULL, NULL, NULL, NULL, 3),
(N'134826', '2024-03-10', '2024-11-15', N'10 лет лишения свободы', N'5 лет лишения свободы', N'Лишение свободы (реальный)', 100000.00, N'Смягчение наказания', 1),
(N'221027', '2025-06-01', NULL, N'3 года лишения свободы', NULL, NULL, NULL, NULL, 2),
(N'458133', '2025-08-12', '2026-01-20', N'Штраф до 300 000 руб.', N'Штраф 250 000 руб.', N'Штраф', 250000.00, N'Решение в пользу клиента', 1);

INSERT INTO lawyers_specializations (lawyer_id, specialization_id) VALUES
(1, 1),
(1, 2),
(2, 2),
(3, 2),
(3, 3),
(4, 3);

INSERT INTO lawyers_cases (lawyer_id, case_id) VALUES
(1, 1),
(1, 4),
(2, 2),
(2, 5),
(3, 3),
(3, 6);

INSERT INTO customers (first_name, last_name, gender, address, passport_data, phone_number, email) VALUES
(N'Алексей', N'Сидоров', N'Мужчина', N'г. Москва, ул. Арбат, д. 7', N'4510 112233', N'+79994445566', N'sidorov@email.ru'),
(N'Мария', N'Никитина', N'Женщина', N'г. Казань, ул. Баумана, д. 2', N'4016 998877', N'+79995556677', N'nikitina@email.ru');