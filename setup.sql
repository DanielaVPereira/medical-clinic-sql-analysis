CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    specialty TEXT NOT NULL,
    consultation_fee REAL NOT NULL
);

CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    birth_year INTEGER,
    city TEXT,
    insurance_type TEXT
);

CREATE TABLE appointments (
    appointment_id INTEGER PRIMARY KEY,
    patient_id INTEGER,
    doctor_id INTEGER,
    appointment_date TEXT,
    status TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    appointment_id INTEGER,
    amount_paid REAL,
    payment_method TEXT,
    payment_status TEXT,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

INSERT INTO doctors VALUES
(1, 'Dr. Sofia Martins', 'Cardiology', 90.00),
(2, 'Dr. Miguel Ferreira', 'Dermatology', 75.00),
(3, 'Dr. Ana Rodrigues', 'Orthopedics', 85.00),
(4, 'Dr. Tiago Silva', 'Pediatrics', 65.00);

INSERT INTO patients VALUES
(101, 'Mariana Costa', 1988, 'Lisboa', 'Médis'),
(102, 'João Almeida', 1975, 'Santarém', 'Private'),
(103, 'Beatriz Santos', 2018, 'Azambuja', 'Multicare'),
(104, 'Carlos Oliveira', 1962, 'Leiria', 'SNS'),
(105, 'Inês Pereira', 1995, 'Lisboa', 'Médis'),
(106, 'Rui Carvalho', 1981, 'Vila Franca de Xira', 'Private');

INSERT INTO appointments VALUES
(1001, 101, 1, '2026-10-02', 'Completed'),
(1002, 102, 3, '2026-10-03', 'Completed'),
(1003, 103, 4, '2026-10-05', 'No-Show'),
(1004, 104, 1, '2026-10-07', 'Completed'),
(1005, 105, 2, '2026-10-10', 'Completed'),
(1006, 106, 3, '2026-10-12', 'Cancelled'),
(1007, 101, 2, '2026-10-15', 'Completed'),
(1008, 102, 1, '2026-10-18', 'No-Show'),
(1009, 103, 4, '2026-10-20', 'Completed'),
(1010, 105, 1, '2026-10-25', 'Completed');

INSERT INTO payments VALUES
(501, 1001, 90.00, 'Insurance', 'Paid'),
(502, 1002, 85.00, 'Card', 'Paid'),
(503, 1004, 90.00, 'Cash', 'Paid'),
(504, 1005, 75.00, 'Insurance', 'Pending'),
(505, 1007, 75.00, 'Card', 'Paid'),
(506, 1009, 65.00, 'Insurance', 'Paid'),
(507, 1010, 90.00, 'Insurance', 'Pending');
