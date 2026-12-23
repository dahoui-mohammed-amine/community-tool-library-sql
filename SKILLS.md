# Skills used

S1.4 — 03_queries.sql line 3: WHERE and IS NULL isolate open loans overdue by a fixed date.
S1.6 — 03_queries.sql line 5: ORDER BY makes the unused-tool list easy to inspect.
S2.4 — 03_queries.sql line 15: NVL treats unknown repair costs as zero for recorded spend.
S2.5 — 03_queries.sql line 21: CASE classifies replacement cost into two bands.
S3.1 — 03_queries.sql line 9: an inner join connects loans to tool categories.
S3.2 — 03_queries.sql line 5: a left join preserves tools with no matching loan.
S4.1 — 03_queries.sql line 11: COUNT and AVG summarize late returns.
S4.2 — 03_queries.sql line 13: GROUP BY and HAVING find frequent borrowers.
S5.1 — 03_queries.sql line 17: a scalar subquery supplies the average replacement cost.
S5.2 — 03_queries.sql line 7: correlated NOT EXISTS finds members without loans.
S6.2 — 01_schema.sql line 2: CREATE TABLE defines the member entity and data types.
S6.3 — 01_schema.sql lines 2–5: primary, foreign, NOT NULL, UNIQUE and CHECK constraints protect the relationships and values.
