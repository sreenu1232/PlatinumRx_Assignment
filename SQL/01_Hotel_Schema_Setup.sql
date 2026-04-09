DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id         VARCHAR(50) PRIMARY KEY,
    name            VARCHAR(100),
    phone_number    VARCHAR(20),
    mail_id         VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id   VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no      VARCHAR(50),
    user_id      VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id   VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10, 2)
);

CREATE TABLE booking_commercials (
    id            VARCHAR(50) PRIMARY KEY,
    booking_id    VARCHAR(50),
    bill_id       VARCHAR(50),
    bill_date     DATETIME,
    item_id       VARCHAR(50),
    item_quantity DECIMAL(10, 2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id)    REFERENCES items(item_id)
);

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('usr-sree-001', 'N Sreenivasulu',  '9845112233', 'sreenivasulu.n@gmail.com',  '14, 5th Cross, Koramangala 4th Block, Bangalore 560034'),
('usr-priy-002', 'Priya Ramesh',    '9741098765', 'priya.ramesh92@gmail.com',  '32, 8th Main Road, HSR Layout Sector 2, Bangalore 560102'),
('usr-kira-003', 'Kiran Gowda',     '8197653421', 'kiran.gowda88@gmail.com',   '7, 3rd Cross, Indiranagar Stage 1, Bangalore 560038'),
('usr-anit-004', 'Anitha Suresh',   '7619283745', 'anitha.suresh@gmail.com',   '21, 12th Cross, Jayanagar 3rd Block, Bangalore 560011');

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-001', 'Tawa Paratha',   18.00),
('itm-002', 'Mix Veg',        89.00),
('itm-003', 'Butter Chicken', 220.00),
('itm-004', 'Dal Tadka',      99.00),
('itm-005', 'Veg Biryani',    130.00),
('itm-006', 'Masala Chai',    40.00),
('itm-007', 'Rasmalai',       65.00);

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-mar-001', '2026-03-02 07:36:48', '101', 'usr-sree-001'),
('bk-mar-002', '2026-03-05 10:00:00', '205', 'usr-sree-001'),
('bk-mar-003', '2026-03-20 14:30:00', '310', 'usr-sree-001'),
('bk-apr-001', '2026-04-12 09:00:00', '102', 'usr-priy-002'),
('bk-mar-004', '2026-03-08 11:00:00', '402', 'usr-priy-002'),
('bk-apr-002', '2026-04-15 16:00:00', '201', 'usr-kira-003'),
('bk-apr-003', '2026-04-01 08:00:00', '303', 'usr-kira-003'),
('bk-apr-004', '2026-04-25 13:00:00', '110', 'usr-anit-004'),
('bk-mar-005', '2026-03-30 18:00:00', '214', 'usr-anit-004');

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('bc-001', 'bk-mar-001', 'bl-mar-001', '2026-03-02 12:03:22', 'itm-001', 3),
('bc-002', 'bk-mar-001', 'bl-mar-001', '2026-03-02 12:03:22', 'itm-002', 1),
('bc-003', 'bk-mar-002', 'bl-mar-002', '2026-03-05 13:00:00', 'itm-003', 2),
('bc-004', 'bk-mar-002', 'bl-mar-002', '2026-03-05 13:00:00', 'itm-004', 3),
('bc-005', 'bk-mar-002', 'bl-mar-002', '2026-03-05 13:00:00', 'itm-006', 2),
('bc-006', 'bk-mar-003', 'bl-mar-003', '2026-03-20 20:00:00', 'itm-005', 4),
('bc-007', 'bk-mar-003', 'bl-mar-003', '2026-03-20 20:00:00', 'itm-007', 5),
('bc-008', 'bk-apr-001', 'bl-apr-001', '2026-04-12 14:00:00', 'itm-003', 3),
('bc-009', 'bk-apr-001', 'bl-apr-001', '2026-04-12 14:00:00', 'itm-004', 2),
('bc-010', 'bk-apr-001', 'bl-apr-001', '2026-04-12 14:00:00', 'itm-001', 5),
('bc-011', 'bk-mar-004', 'bl-mar-004', '2026-03-08 18:00:00', 'itm-002', 2),
('bc-012', 'bk-mar-004', 'bl-mar-004', '2026-03-08 18:00:00', 'itm-006', 3),
('bc-013', 'bk-apr-002', 'bl-apr-002', '2026-04-15 21:00:00', 'itm-005', 2),
('bc-014', 'bk-apr-002', 'bl-apr-002', '2026-04-15 21:00:00', 'itm-003', 1),
('bc-015', 'bk-apr-004', 'bl-apr-004', '2026-04-25 19:00:00', 'itm-003', 5),
('bc-016', 'bk-apr-004', 'bl-apr-004', '2026-04-25 19:00:00', 'itm-007', 10),
('bc-017', 'bk-apr-004', 'bl-apr-004', '2026-04-25 19:00:00', 'itm-005', 3),
('bc-018', 'bk-mar-005', 'bl-mar-005', '2026-03-30 22:00:00', 'itm-007', 8),
('bc-019', 'bk-mar-005', 'bl-mar-005', '2026-03-30 22:00:00', 'itm-001', 6);
