SELECT doctor_num, oms_num, visit_time, visit_amount
FROM (
    SELECT 
        doctor_num, 
        oms_num, 
        visit_time, 
        visit_amount,
        ROW_NUMBER() OVER (PARTITION BY oms_num ORDER BY visit_time ASC) AS rn
    FROM talons
) AS sub
WHERE rn = 1;
Нахожу первый визит для каждого пациента с помощью ROW_NUMBER(). Внутренний запрос нумерует визиты по дате, внешний — фильтрует только строки с номером 1. Паттерн «Filtering on a Window Function».
  SELECT 
    doctor_num,
    visit_amount,
    visit_time,
    SUM(visit_amount) OVER (
        PARTITION BY doctor_num 
        ORDER BY visit_time
    ) AS sum_doc_amount
FROM talons;
Расчёт накопительного итога (running total) с помощью SUM() как оконной функции. Для каждого врача отдельно, в хронологическом порядке визитов.
  SELECT 
    doctor_num,
    visit_amount,
    visit_time,
    IFNULL(
        visit_amount - LAG(visit_amount) OVER (
            PARTITION BY doctor_num 
            ORDER BY visit_time
        ), 
        0
    ) AS diff
FROM talons
ORDER BY doctor_num, visit_time;
Расчёт дельты (разницы) между текущей и предыдущей стоимостью визита с помощью LAG(). Первое значение в группе обрабатывается через IFNULL() — заменяется на 0, так как предыдущей строки нет.
  SELECT p.full_name
FROM patients p
WHERE EXISTS (
    SELECT 1
    FROM talons t
    JOIN doctors d ON t.doctor_num = d.doctor_num
    WHERE t.oms_num = p.oms_num AND d.spec = 'терапевт'
)
AND NOT EXISTS (
    SELECT 1
    FROM talons t2
    WHERE t2.oms_num = p.oms_num AND t2.doctor_num <> 1
);
Паттерн «Anti-Join»: находим пациентов, которые были у терапевта (EXISTS), но при этом НЕ были у других врачей (NOT EXISTS). Чистое решение без GROUP BY и HAVING.
  SELECT 
    doctor_num,
    visit_amount,
    ROUND(
        visit_amount / MAX(visit_amount) OVER (PARTITION BY doctor_num) * 100
    ) AS percent_amount
FROM talons;
асчёт процента от максимального значения в группе. Использую MAX() OVER (PARTITION BY doctor_num) для получения максимума без схлопывания строк, затем делю и умножаю на 100, округляю ROUND(). Классическая задача из аналитики.
