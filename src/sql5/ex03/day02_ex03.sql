SELECT vgd.generated_date AS missing_date
FROM v_generated_dates vgd
EXCEPT
SELECT visit_date
FROM person_visits
ORDER BY missing_date;