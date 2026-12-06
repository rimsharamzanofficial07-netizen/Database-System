9: Predict the output. Write your prediction first, then run each query and record the actual result. On MySQL or SQL Server, translate each query using Section 7.7 (for example, omit FROM dual on SQL Server).

| **Query** | **Your prediction** | **Actual output** |
| :--- | :--- | :--- |
| `SELECT NVL(NULL,'N/A'), NULLIF(10,10), NULLIF(10,20) FROM dual;` | `N/A`, `NULL`, `10` | `N/A`, `NULL`, `10` |
| `SELECT TO_CHAR(1250.5,'9,999.99'), TO_NUMBER('45') + 5 FROM dual;` | `1,250.50`, `50` | `1,250.50`, `50` |
| `SELECT DECODE(2,1,'one',2,'two','other'), COALESCE(NULL,NULL,'C') FROM dual;` | `two`, `C` | `two`, `C` |

###
<img width="975" height="185" alt="image" src="https://github.com/user-attachments/assets/c54f592a-c22e-43b7-8961-f9f5fe96decb" />

###
<img width="975" height="194" alt="image" src="https://github.com/user-attachments/assets/dad2d4fe-001a-4911-9ddf-0a7f83dcbeb1" />

###
<img width="423" height="227" alt="image" src="https://github.com/user-attachments/assets/ecbc8c1e-288b-44b8-99b9-01c1a8a8fee0" />
