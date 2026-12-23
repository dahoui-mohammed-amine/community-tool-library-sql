# Oracle FreeSQL results

Run on 23 December 2026 in Oracle FreeSQL, using 01_schema.sql, 02_data.sql, 03_queries.sql and 04_transaction.sql in order. These are manually transcribed from Script Output; the output download failed.

Schema: MEMBERS, TOOLS, LOANS and REPAIRS created. Seed: 25 members, 30 tools, 60 loans and 12 repairs inserted; commit complete.

## Query results
1. Open loans overdue as of 2026-04-01: 12.
2. Never-borrowed tools: Tool 25, Tool 26, Tool 27, Tool 28, Tool 29, Tool 30.
3. Members with no loans: Member 21, Member 22, Member 23, Member 24, Member 25.
4. Loans by category: Garden 20, Kitchen 20, Repair 20.
5. Late returned loans: 12; average days late: 3.
6. Members with at least three loans: Member 01 through Member 20, each with 3.
7. Open repairs: 3; recorded cost: 0.
8. Tools above average replacement cost: 15.
9. Repair cost entries: 9; total cost: 99.
10. Replacement-cost bands: HIGH 11, LOW 19.

## Transaction
Loan 5 was due 2026-01-13 before the savepoint. The update affected 12 open loans. Rollback to the savepoint completed; loan 5 was still due 2026-01-13 afterward. Commit completed. The post-rollback check explicitly sampled loan 5.
