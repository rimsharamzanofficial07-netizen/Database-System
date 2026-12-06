Task 2: Complete the justification table. For every relationship give the connectivity, the (min,max) cardinality at both ends, and the business rule that supports it.

| **Relationship** | **Connectivity** | **Cardinality** | **Business-rule justification** |
| :--- | :---: | :--- | :--- |
| **Customer – Orders** | `1:M` | Customer `(0,N)` ; Orders `(1,1)` | A customer may place zero or many orders. Each order belongs to exactly one customer. |
| **Orders – Order_Item** | `1:M` | Orders `(1,N)` ; Order_Item `(1,1)` | Each order contains one or more order items. Each order item belongs to exactly one order. |
| **Order_Item – Book** | `M:1` | Order_Item `(1,1)` ; Book `(0,N)` | Each order item refers to exactly one book. A book may appear in zero or many order items. |
| **Publisher – Book** | `1:M` | Publisher `(0,N)` ; Book `(1,1)` | A publisher may publish zero or many books. Each book is published by exactly one publisher. |
