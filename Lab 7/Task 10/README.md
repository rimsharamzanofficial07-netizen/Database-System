Task 10: Predict the output. Write your prediction first, then run each query and record the actual result. On MySQL or SQL Server use the versions in Appendix A where they differ.

| **Query** | **Your prediction** | **Actual output** |
| :--- | :--- | :--- |
| `SELECT COUNT(*), COUNT(supervisor_id) FROM staff;` | `6`, `5` | `6`, `5` |
| `SELECT ward_id, COUNT(*) FROM bill WHERE amount > 20000 GROUP BY ward_id;` | `3`, `4` | `3`, `4` |
| `SELECT staff_id, SUM(amount) FROM bill GROUP BY staff_id HAVING AVG(amount) > 33000;` | `4`, `179000` | `4`, `179000` |
