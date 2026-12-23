-- Expected results are calculated from the synthetic seed; verify by running on Oracle.
-- 1. How many loans are overdue on 1 April 2026? Expected: 12.
SELECT COUNT(*) AS overdue FROM loans WHERE returned_on IS NULL AND due_on < DATE '2026-04-01';
-- 2. Which tools have never been borrowed? Expected: Tool 25 through Tool 30.
SELECT t.tool_name FROM tools t LEFT JOIN loans l ON l.tool_id = t.tool_id WHERE l.loan_id IS NULL ORDER BY t.tool_name;
-- 3. Which members have never borrowed? Expected: Member 21 through Member 25.
SELECT m.display_name FROM members m WHERE NOT EXISTS (SELECT 1 FROM loans l WHERE l.member_id = m.member_id) ORDER BY m.display_name;
-- 4. How many loans were made in each category? Expected: Garden 20, Kitchen 20, Repair 20.
SELECT t.category, COUNT(*) AS loan_count FROM tools t JOIN loans l ON l.tool_id = t.tool_id GROUP BY t.category ORDER BY t.category;
-- 5. How many returned loans were late and by how much on average? Expected: 12, 3 days.
SELECT COUNT(*) AS late_count, AVG(returned_on - due_on) AS average_days_late FROM loans WHERE returned_on > due_on;
-- 6. Who borrowed at least three times? Expected: Members 01 through 20, three each.
SELECT m.display_name, COUNT(*) AS loan_count FROM members m JOIN loans l ON l.member_id = m.member_id GROUP BY m.display_name HAVING COUNT(*) >= 3 ORDER BY m.display_name;
-- 7. How many repairs are open and what cost has been recorded? Expected: 3, 0.
SELECT COUNT(*) AS open_repairs, SUM(NVL(cost, 0)) AS recorded_cost FROM repairs WHERE closed_on IS NULL;
-- 8. How many tools cost more to replace than the average tool? Expected: 15.
SELECT COUNT(*) AS above_average FROM tools WHERE replacement_cost > (SELECT AVG(replacement_cost) FROM tools);
-- 9. What is the recorded repair spend? Expected: 9 cost entries, total 99.
SELECT COUNT(cost) AS cost_entries, SUM(cost) AS total_cost FROM repairs;
-- 10. How many tools are high-cost (50 or more) versus low-cost? Expected: HIGH 11, LOW 19.
SELECT CASE WHEN replacement_cost >= 50 THEN 'HIGH' ELSE 'LOW' END AS cost_band, COUNT(*) AS tools_in_band FROM tools GROUP BY CASE WHEN replacement_cost >= 50 THEN 'HIGH' ELSE 'LOW' END ORDER BY cost_band;
