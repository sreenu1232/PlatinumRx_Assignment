SELECT u.user_id, b.room_no AS last_booked_room
FROM users u
JOIN (
    SELECT
        user_id,
        room_no,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
    FROM bookings
) b ON u.user_id = b.user_id AND b.rn = 1;


SELECT
    bk.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings bk
JOIN booking_commercials bc ON bk.booking_id = bc.booking_id
JOIN items i                ON bc.item_id    = i.item_id
WHERE YEAR(bk.booking_date)  = 2026
  AND MONTH(bk.booking_date) = 3
GROUP BY bk.booking_id;


SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date)  = 2026
  AND MONTH(bc.bill_date) = 4
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


WITH monthly_item_totals AS (
    SELECT
        MONTH(bc.bill_date)   AS month_num,
        i.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2026
    GROUP BY MONTH(bc.bill_date), i.item_id, i.item_name
),
ranked AS (
    SELECT
        month_num,
        item_id,
        item_name,
        total_qty,
        RANK() OVER (PARTITION BY month_num ORDER BY total_qty DESC) AS rank_desc,
        RANK() OVER (PARTITION BY month_num ORDER BY total_qty ASC)  AS rank_asc
    FROM monthly_item_totals
)
SELECT
    month_num,
    MAX(CASE WHEN rank_desc = 1 THEN item_name END) AS most_ordered_item,
    MAX(CASE WHEN rank_asc  = 1 THEN item_name END) AS least_ordered_item
FROM ranked
WHERE rank_desc = 1 OR rank_asc = 1
GROUP BY month_num
ORDER BY month_num;


WITH user_monthly_bill AS (
    SELECT
        MONTH(bc.bill_date)                 AS month_num,
        bk.user_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill_value
    FROM booking_commercials bc
    JOIN bookings bk ON bc.booking_id = bk.booking_id
    JOIN items    i  ON bc.item_id    = i.item_id
    WHERE YEAR(bc.bill_date) = 2026
    GROUP BY MONTH(bc.bill_date), bk.user_id
),
ranked_bills AS (
    SELECT
        month_num,
        user_id,
        total_bill_value,
        DENSE_RANK() OVER (PARTITION BY month_num ORDER BY total_bill_value DESC) AS bill_rank
    FROM user_monthly_bill
)
SELECT
    rb.month_num,
    u.user_id,
    u.name,
    rb.total_bill_value AS second_highest_bill_value
FROM ranked_bills rb
JOIN users u ON rb.user_id = u.user_id
WHERE rb.bill_rank = 2
ORDER BY rb.month_num;
