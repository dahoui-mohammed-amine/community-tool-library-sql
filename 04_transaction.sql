-- Protect against accidentally extending every open loan by 30 days.
-- Before and after rollback, loan 5 should be due on 2026-01-13.
SELECT loan_id, TO_CHAR(due_on, 'YYYY-MM-DD') AS due_date FROM loans WHERE loan_id = 5;
SAVEPOINT before_mistake;
UPDATE loans SET due_on = due_on + 30 WHERE returned_on IS NULL;
ROLLBACK TO before_mistake;
SELECT loan_id, TO_CHAR(due_on, 'YYYY-MM-DD') AS due_date FROM loans WHERE loan_id = 5;
COMMIT;
