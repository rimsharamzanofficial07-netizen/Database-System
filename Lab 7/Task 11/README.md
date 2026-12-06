A manager receives a billing report that says "average discount per bill: 1,900". It was built with AVG(discount). The manager approves a budget on this figure, and nobody has corrected it for a month. Complete the table as a transparent risk report you would send to the manager.

| **Item** | **Your answer** |
| :--- | :--- |
| **What went wrong, in plain words** | The `AVG(discount)` function ignored `NULL` values and calculated the average using only recorded discounts. |
| **Which rows were left out** | The 5 bills having `NULL` discounts were left out. |
| **The fix and the function used** | Use `AVG(IFNULL(discount, 0))` to treat `NULL` discounts as zero. |
| **Risk if the problem is not reported** | The manager may approve an incorrect budget because the average discount is higher than the actual average for all bills. |
