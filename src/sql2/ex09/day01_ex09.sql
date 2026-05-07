SELECT name AS pizzeria_name
FROM pizzeria
WHERE id NOT IN (SELECT pizzeria_id FROM person_visits)
ORDER BY pizzeria_name;

SELECT name AS pizzeria_name
FROM pizzeria p
WHERE NOT EXISTS (SELECT 1 FROM person_visits pv WHERE pv.pizzeria_id = p.id)
ORDER BY pizzeria_name;