): For the requirement "A customer can have orders", write four clarification questions you would ask the client. For each, give the answer you assume and state which cardinality or entity changes in the diagram.

| **Clarification question** | **Assumed answer** | **Effect on the design** |
| :--- | :--- | :--- |
| Can a customer have no orders? | Yes, a customer may have zero orders. | Customer cardinality is `(0,N)`. |
| Can one customer place multiple orders? | Yes, a customer can place many orders. | Relationship is one-to-many (`1:M`). |
| Can one order belong to multiple customers? | No, each order belongs to only one customer. | Order cardinality is `(1,1)`. |
| Should every order have a unique OrderID? | Yes, every order has a unique OrderID. | `OrderID` becomes the primary key of `Orders`. |
