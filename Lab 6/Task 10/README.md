10: Predict the output. Write your prediction first, then run each query and record the actual result. On MySQL or SQL Server use the versions in Appendix A where they differ.


| **Query** | **Your prediction** | **Actual output** |
| :--- | :--- | :--- |
| `SELECT COUNT(*) FROM staff CROSS JOIN ward;` | `6 × 3 = 18 rows` | `18` |
| `SELECT COUNT(*) FROM staff s JOIN technician t ON s.staff_id = t.staff_id;` | `2 rows` | `2` |
| `SELECT w.ward_name, n.staff_id FROM ward w LEFT JOIN nurse n ON n.ward_id = w.ward_id WHERE w.ward_id = 2;` |`Maternity`, `NULL` | `Maternity`, `NULL` |

###
<img width="153" height="83" alt="image" src="https://github.com/user-attachments/assets/c0b93ab1-699a-4e89-aa54-03d94bc9d67a" />

###
<img width="153" height="66" alt="image" src="https://github.com/user-attachments/assets/429dbb2d-222e-424f-9101-b74151731b31" />

###
<img width="153" height="72" alt="image" src="https://github.com/user-attachments/assets/36d541d8-af6e-4e2d-975a-f77c600d31a4" />
