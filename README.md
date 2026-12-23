# Community tool library

A volunteer-run lending library needs to know which tools are overdue, unused or costly to maintain. Paper records make those questions difficult. This fictional database connects loans with repair history so the coordinator can consider maintenance and purchasing together.

## Model
Members 1 --- many Loans many --- 1 Tools 1 --- many Repairs
Each loan belongs to one member and one tool; each repair belongs to one tool. Members and tools can exist without loans, and tools can exist without repairs. NULL means a loan or repair is still open, or a note or cost is not yet known.

## Idea and decision
The angle is to compare use, replacement value and repair workload rather than merely count inventory. In the invented seed, six of 30 tools have never been borrowed. The coordinator could inspect these idle items before buying more, while checking repair needs separately. This is a prompt for investigation, not evidence about a real library.

## Run
Use an empty Oracle schema and run 01_schema.sql, 02_data.sql, 03_queries.sql, then 04_transaction.sql in order. Run the transaction in one session with autocommit off; otherwise the savepoint cannot undo the update. The schema and seed are not idempotent; use a fresh schema for a repeat run. The seed creates 127 fictional rows and contains no personal data.
Query comments give calculated expected results, not captured execution output. Run on Oracle and compare before submission. The transaction should show loan 5 due on 2026-01-13 both before and after rollback.


Observed Oracle FreeSQL results are summarized in [RESULTS.md](RESULTS.md).
