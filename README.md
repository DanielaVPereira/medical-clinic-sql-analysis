# Medical Clinic SQL Analysis

Relational SQLite database project modeling a medical clinic (`doctors`, `patients`, `appointments`, and `payments`) to analyze specialty billing, appointment no-shows, repeat patients, pending insurance payments, and revenue by insurance type.

## Project Structure
* `setup.sql` — Schema creation (`PRIMARY KEY` and `FOREIGN KEY`) and sample dataset insertion.
* `queries.sql` — Five business analysis queries using `JOIN`, `LEFT JOIN`, `CASE WHEN`, `HAVING`, CTEs (`WITH`), and `COALESCE`.

## Key Insights
* **Specialty Billing:** Cardiology leads billed completed appointments (`180.00`).
* **Operational Impact:** `No-Show` appointments represent lost slots that can be reduced with reminders.
* **Repeat Patients:** Filtered groups with `HAVING` to identify patients with two or more appointments.
* **Pending Payments:** Used a CTE (`WITH`) to isolate pending balances (`165.00` under `Insurance`).
* **Insurance Revenue:** Combined inner and left joins to compare total revenue across coverage types.
