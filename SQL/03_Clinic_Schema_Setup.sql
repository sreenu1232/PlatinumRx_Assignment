DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

CREATE TABLE clinics (
    cid         VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city        VARCHAR(100),
    state       VARCHAR(100),
    country     VARCHAR(100)
);

CREATE TABLE customer (
    uid    VARCHAR(50) PRIMARY KEY,
    name   VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid           VARCHAR(50) PRIMARY KEY,
    uid           VARCHAR(50),
    cid           VARCHAR(50),
    amount        DECIMAL(12, 2),
    datetime      DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid         VARCHAR(50) PRIMARY KEY,
    cid         VARCHAR(50),
    description VARCHAR(200),
    amount      DECIMAL(12, 2),
    datetime    DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-001', 'Arogya Clinic',          'Bangalore', 'Karnataka', 'India'),
('cnc-002', 'Suraksha Health Centre', 'Bangalore', 'Karnataka', 'India'),
('cnc-003', 'Wellness Plus Clinic',   'Mysuru',    'Karnataka', 'India'),
('cnc-004', 'Jeevana Clinic',         'Hubli',     'Karnataka', 'India'),
('cnc-005', 'Swasthya Medical',       'Mangalore', 'Karnataka', 'India'),
('cnc-006', 'Nirmala Health Clinic',  'Belgaum',   'Karnataka', 'India');

INSERT INTO customer (uid, name, mobile) VALUES
('cust-001', 'Ramesh Kumar',   '9845001122'),
('cust-002', 'Kavitha Nair',   '9741002233'),
('cust-003', 'Suresh Babu',    '8197003344'),
('cust-004', 'Meera Krishnan', '7619004455'),
('cust-005', 'Anil Sharma',    '9632005566'),
('cust-006', 'Deepa Rao',      '8523006677'),
('cust-007', 'Venkatesh M',    '9874007788'),
('cust-008', 'Lakshmi Devi',   '7412008899'),
('cust-009', 'Rajesh Hegde',   '9561009900'),
('cust-010', 'Sunita Patil',   '8796010011'),
('cust-011', 'Mahesh Gowda',   '9087011122'),
('cust-012', 'Pooja Reddy',    '7523012233');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-001', 'cust-001', 'cnc-001', 24999, '2026-03-02 10:00:00', 'app'),
('ord-002', 'cust-002', 'cnc-001', 15000, '2026-03-05 11:00:00', 'walk-in'),
('ord-003', 'cust-003', 'cnc-002', 32000, '2026-03-07 12:00:00', 'app'),
('ord-004', 'cust-004', 'cnc-003', 8000,  '2026-03-10 09:00:00', 'phone'),
('ord-005', 'cust-005', 'cnc-004', 45000, '2026-03-12 14:00:00', 'website'),
('ord-006', 'cust-006', 'cnc-001', 18000, '2026-03-14 10:30:00', 'walk-in'),
('ord-007', 'cust-007', 'cnc-002', 27500, '2026-03-17 16:00:00', 'app'),
('ord-008', 'cust-008', 'cnc-005', 12000, '2026-03-19 11:00:00', 'phone'),
('ord-009', 'cust-009', 'cnc-006', 50000, '2026-03-21 13:00:00', 'website'),
('ord-010', 'cust-010', 'cnc-001', 9500,  '2026-03-24 09:00:00', 'walk-in'),
('ord-011', 'cust-011', 'cnc-003', 22000, '2026-03-26 15:00:00', 'app'),
('ord-012', 'cust-012', 'cnc-004', 38000, '2026-03-28 10:00:00', 'phone'),
('ord-013', 'cust-001', 'cnc-002', 14000, '2026-04-01 11:00:00', 'website'),
('ord-014', 'cust-002', 'cnc-003', 6000,  '2026-04-03 14:00:00', 'walk-in'),
('ord-015', 'cust-003', 'cnc-004', 42000, '2026-04-05 09:30:00', 'app'),
('ord-016', 'cust-004', 'cnc-005', 31000, '2026-04-07 16:00:00', 'phone'),
('ord-017', 'cust-005', 'cnc-006', 55000, '2026-04-09 10:00:00', 'website'),
('ord-018', 'cust-006', 'cnc-001', 17500, '2026-04-11 12:00:00', 'walk-in'),
('ord-019', 'cust-007', 'cnc-002', 28000, '2026-04-13 09:00:00', 'app'),
('ord-020', 'cust-008', 'cnc-003', 11000, '2026-04-15 11:00:00', 'phone'),
('ord-021', 'cust-009', 'cnc-004', 47000, '2026-04-17 15:00:00', 'website'),
('ord-022', 'cust-010', 'cnc-005', 36000, '2026-04-19 13:00:00', 'walk-in'),
('ord-023', 'cust-011', 'cnc-006', 62000, '2026-04-21 10:00:00', 'app'),
('ord-024', 'cust-012', 'cnc-001', 21000, '2026-04-23 14:00:00', 'phone'),
('ord-025', 'cust-001', 'cnc-002', 19500, '2026-04-25 09:00:00', 'website'),
('ord-026', 'cust-002', 'cnc-003', 8500,  '2026-04-27 11:00:00', 'walk-in'),
('ord-027', 'cust-003', 'cnc-004', 53000, '2026-04-28 13:00:00', 'app'),
('ord-028', 'cust-004', 'cnc-005', 29000, '2026-04-29 16:00:00', 'phone'),
('ord-029', 'cust-005', 'cnc-006', 71000, '2026-04-30 10:00:00', 'website'),
('ord-030', 'cust-006', 'cnc-001', 16000, '2026-04-30 12:00:00', 'walk-in');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-001', 'cnc-001', 'first-aid supplies',    557,   '2026-03-01 07:36:48'),
('exp-002', 'cnc-001', 'staff salaries',         80000, '2026-03-31 00:00:00'),
('exp-003', 'cnc-002', 'medicines restock',      12000, '2026-03-05 08:00:00'),
('exp-004', 'cnc-002', 'staff salaries',         70000, '2026-03-31 00:00:00'),
('exp-005', 'cnc-003', 'rent',                   25000, '2026-03-01 00:00:00'),
('exp-006', 'cnc-003', 'staff salaries',         60000, '2026-03-31 00:00:00'),
('exp-007', 'cnc-004', 'equipment maintenance',  15000, '2026-03-10 10:00:00'),
('exp-008', 'cnc-004', 'staff salaries',         90000, '2026-03-31 00:00:00'),
('exp-009', 'cnc-005', 'medicines restock',      8000,  '2026-03-12 09:00:00'),
('exp-010', 'cnc-005', 'staff salaries',         75000, '2026-03-31 00:00:00'),
('exp-011', 'cnc-006', 'rent',                   40000, '2026-03-01 00:00:00'),
('exp-012', 'cnc-006', 'staff salaries',         120000,'2026-03-31 00:00:00'),
('exp-013', 'cnc-001', 'utilities',              5000,  '2026-04-05 00:00:00'),
('exp-014', 'cnc-001', 'staff salaries',         80000, '2026-04-30 00:00:00'),
('exp-015', 'cnc-002', 'staff salaries',         70000, '2026-04-30 00:00:00'),
('exp-016', 'cnc-003', 'utilities',              4500,  '2026-04-08 00:00:00'),
('exp-017', 'cnc-003', 'staff salaries',         60000, '2026-04-30 00:00:00'),
('exp-018', 'cnc-004', 'staff salaries',         90000, '2026-04-30 00:00:00'),
('exp-019', 'cnc-005', 'staff salaries',         75000, '2026-04-30 00:00:00'),
('exp-020', 'cnc-006', 'staff salaries',         120000,'2026-04-30 00:00:00');
