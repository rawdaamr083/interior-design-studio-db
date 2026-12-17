 # Interior Design Studio: Relational Database

A relational database for an interior design studio, built with **SQL Server (T-SQL)**. It manages clients, designers, suppliers, furniture, projects, and quotes.

## Files

| File | Description |
|------|-------------|
| `pro_phase11.sql` | Phase 1: creates the database and all tables with their constraints |
| `phase2.sql` | Phase 2: sample data, update/delete statements, queries, joins, aggregates, and views |
| `ERD.png` | Entity-Relationship Diagram |
| `schema.jpeg` | Relational schema (tables and foreign keys) |
| `Old_Interior_design_studio_.pdf` | Handwritten notes explaining the relationships and the table dependency tree |

## Database Design

**8 tables:** `clients`, `designers`, `supplier`, `projects`, `furniture`, `quotes`, `project_designer`, `project_furniture`.

### Relationships

| Relationship | Type | Meaning |
|---|---|---|
| Client → Projects | One-to-Many | A client can have many projects, and each project belongs to one client |
| Supplier → Furniture | One-to-Many | A supplier provides many furniture items, and each item comes from one supplier |
| Project → Quotes | One-to-Many | A project can have several quotes, and each quote belongs to one project |
| Projects ↔ Furniture | Many-to-Many | Implemented with the `project_furniture` junction table |
| Projects ↔ Designers | Many-to-Many | Implemented with the `project_designer` junction table |

## Features

- Primary keys with `IDENTITY` columns
- Foreign keys between all related tables
- Composite primary keys on the junction tables
- `UNIQUE` constraints on phone and email
- `CHECK` constraints: designer specialization, price > 0, quantity >= 0, project start date before end date
- `DEFAULT` constraints for project and quote status
- A database with multiple data and log files

## Queries in `phase2.sql`

1. **Data manipulation:** `INSERT`, `UPDATE`, `DELETE`, copying a table with `SELECT INTO`, and `TRUNCATE`
2. **Filtering:** aliases, `WHERE`, `LIKE`, `IN`, `BETWEEN`, `ORDER BY`, and a subquery
3. **Joins:** inner join across 3 tables, left, right, and full outer joins
4. **Aggregates:** `MAX`, `MIN`, `AVG`, `SUM`, `COUNT` with `GROUP BY` and `HAVING`
5. **Views:** creating, querying, and dropping views

## How to Run

1. Open SQL Server Management Studio.
2. In `pro_phase11.sql`, change the file paths in `CREATE DATABASE` to a folder on your machine, then run the script.
3. Run `phase2.sql` to insert the sample data and try the queries.

## Author

Rawda Amr Kamal
