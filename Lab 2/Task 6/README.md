Write a query using an arithmetic expression with multiple operators (e.g., Salary + Bonus * 12) and 
another version using parentheses to force a different order.Compare the two results.
Comparison of Results
**Without Parentheses (`Salary + Bonus * 12`):**
Multiplication (`*`) has higher precedence than addition (`+`), so `Bonus * 12` is calculated first and 
then added to `Salary` (for Rimsha & Ali: `75000 + 60000 = 135000`; for Samra: `75000 + 72000 = 147000`)
**With Parentheses (`(Salary + Bonus) * 12`):**
 Parentheses force addition first, so `Salary + Bonus` is added before multiplying by `12`, 
 giving a much larger total (for Rimsha & Ali: `80000 * 12 = 960000`; for Samra: `81000 * 12 = 972000`)
<img width="581" height="331" alt="image" src="https://github.com/user-attachments/assets/b6af3928-4088-4bf7-ad7a-109956073b34" />
<img width="533" height="508" alt="image" src="https://github.com/user-attachments/assets/e55eff8e-3607-43a4-aff8-99ad5622f66f" />
