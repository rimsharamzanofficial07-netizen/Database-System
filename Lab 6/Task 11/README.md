A manager receives a staff report built with an inner join of staff and doctor. It shows only two people, and the manager concludes that the hospital has two staff. Nobody has corrected this for a month. Complete the table as a transparent risk report you would send to the manager.

| **Item** | **Your answer** |
| :--- | :--- |
| **What went wrong, in plain words** | The report used an `INNER JOIN` between `staff` and `doctor`, so it showed only staff members who had a matching doctor record. The manager incorrectly concluded that the hospital had only two staff members. |
| **Which rows were left out** | Sara Malik, Hamza Tariq, Bilal Ahmed and Zainab Ali were left out because they do not have matching records in the `doctor` table. |
| **The fix and the join type used** | Use a `LEFT JOIN` between `staff` and `doctor` to display all staff members, including those who do not have a doctor record. |
| **Risk if the problem is not reported** | The manager may make incorrect staffing, budgeting and resource-allocation decisions because the report gives an incomplete picture of hospital staff. |
