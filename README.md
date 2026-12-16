# SQL Portfolio

Здесь собраны мои решения аналитических задач по SQL (MySQL).

## Что использовано:
- Оконные функции: `ROW_NUMBER()`, `LAG()`, `SUM() OVER()`, `MAX() OVER()`
- CTE (Common Table Expressions) с `WITH`
- Сложные соединения `JOIN` (включая `LEFT JOIN` и подзапросы)
- Обработка `NULL` через `IFNULL()` и `COALESCE()`
- Агрегация и группировка (`GROUP BY`, `HAVING`)

## Задачи:
1. Поиск первых визитов по каждому пациенту (`ROW_NUMBER`)
2. Накопительный итог (Running Total) по врачам
3. Разница с предыдущим значением (`LAG`)
4. Поиск пациентов только у терапевта (`EXISTS` / `NOT EXISTS`)
5. Процент от максимума (`MAX` + `ROUND`)
6. «Дашборд Power BI: анализ ДТП по тяжести и погодным условиям (скриншот: dashboard_preview.png). Данные: MySQL (таблица accidents)»
![Дашборд Power BI](dashboard.png)
## Проекты
- [Анализ ДТП в Power BI (скриншот + .pbix)](./dashboard.png)
