# PlatinumRx Data Analyst Assignment

## Overview

Solutions to the three-part data analyst assessment covering SQL, Spreadsheets, and Python.

---

## Folder Structure

```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql    # DDL + sample data for Hotel system
│   ├── 02_Hotel_Queries.sql         # Part A – Questions 1-5
│   ├── 03_Clinic_Schema_Setup.sql   # DDL + sample data for Clinic system
│   └── 04_Clinic_Queries.sql        # Part B – Questions 1-5
│
├── Spreadsheets/
│   ├── Ticket_Analysis.xlsx         # Excel workbook with data + formulas
│   └── Ticket_Analysis_Instructions.md  # Step-by-step formula guide
│
└── Python/
    ├── 01_Time_Converter.py         # Minutes → human-readable string
    └── 02_Remove_Duplicates.py      # Remove duplicate characters from string
```

---

## SQL – Hotel Management System (Part A)

**Schema:** `users`, `bookings`, `items`, `booking_commercials`

| Q# | Question | Approach |
|----|----------|----------|
| 1 | Last booked room per user | `ROW_NUMBER()` partitioned by `user_id`, ordered by `booking_date DESC` |
| 2 | Booking + total bill amount for Nov 2021 | Join bookings → booking_commercials → items; `SUM(qty * rate)` filtered by month |
| 3 | Bills > 1000 in Oct 2021 | Group by `bill_id`, filter with `HAVING SUM(...) > 1000` |
| 4 | Most/least ordered item per month in 2021 | `RANK()` ASC and DESC over monthly item quantities |
| 5 | Customer with 2nd highest bill per month | `DENSE_RANK()` DESC over per-user monthly totals, pick rank = 2 |

---

## SQL – Clinic Management System (Part B)

**Schema:** `clinics`, `customer`, `clinic_sales`, `expenses`

| Q# | Question | Approach |
|----|----------|----------|
| 1 | Revenue by sales channel for a year | `GROUP BY sales_channel`, `SUM(amount)` |
| 2 | Top 10 most valuable customers | Join customer + clinic_sales, `SUM(amount)`, `ORDER BY DESC LIMIT 10` |
| 3 | Month-wise revenue / expense / profit / status | Separate CTEs for revenue and expense, joined by month; profit = revenue − expense |
| 4 | Most profitable clinic per city per month | `RANK()` DESC over clinic profit within each city |
| 5 | Second least profitable clinic per state per month | `DENSE_RANK()` ASC over clinic profit within each state, pick rank = 2 |

**Note:** Q3 uses `FULL OUTER JOIN` (standard SQL). For MySQL, an equivalent
`LEFT JOIN ... UNION ... LEFT JOIN` alternative is included in the script comments.

---

## Spreadsheets – Ticket Analysis

**File:** `Spreadsheets/Ticket_Analysis.xlsx`

| Q# | Task | Formula/Method |
|----|------|----------------|
| 1 | Populate `ticket_created_at` in feedbacks | `=INDEX(ticket!$B:$B, MATCH(A2, ticket!$E:$E, 0))` |
| 2a | Same-day open+close count per outlet | Helper col `=IF(INT(B2)=INT(C2),"Yes","No")` + `COUNTIFS` |
| 2b | Same-hour open+close count per outlet | Helper col `=IF(AND(INT(B2)=INT(C2), HOUR(B2)=HOUR(C2)),"Yes","No")` + `COUNTIFS` |

---

## Python

### 01_Time_Converter.py

Converts total minutes to a human-readable string using integer division (`//`) and modulo (`%`).

```
130  ->  "2 hrs 10 minutes"
110  ->  "1 hr 50 minutes"
 60  ->  "1 hr 0 minutes"
 45  ->  "45 minutes"
```

### 02_Remove_Duplicates.py

Removes duplicate characters from a string using a `for` loop, preserving the order of first occurrence.

```
"programming"  ->  "progamin"
"aabbcc"       ->  "abc"
"hello world"  ->  "helo wrd"
```

---

## Assumptions

- SQL queries are written in standard SQL (MySQL-compatible). Window functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`) require MySQL 8+.
- "Most/least ordered" (Q A4) is measured by total `item_quantity` summed across all bills in that month.
- "Most valuable customer" (Q B2) means highest total spend (sum of order amounts).
- Profit = Revenue − Expenses, aggregated at the clinic + month level.
- The spreadsheet uses `INT()` to extract the date portion from a datetime serial, which works in both Excel and Google Sheets.
