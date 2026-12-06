A manager receives a pay report that adds salary and commission. Three staff members show an empty total, and nobody has said anything for a month. Complete the table as a transparent risk report you would send to the manager.

| **Item** | **Your answer** |
| :--- | :--- |
| **What went wrong, in plain words** | Commission was `NULL`, so the total salary became `NULL`. |
| **Which rows were affected** | Staff ID `2`, `3`, and `6`. |
| **The fix and the function used** | Use `COALESCE(commission, 0)` to replace `NULL` commission with `0`. Example: `SELECT name, salary + COALESCE(commission, 0) AS total_pay FROM Staff;` |
| **Risk if the problem is not reported** | The pay report will be incomplete and may lead to wrong decisions. |
