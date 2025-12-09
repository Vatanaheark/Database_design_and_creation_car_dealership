PRAGMA foreign_keys = ON;

CREATE TABLE Customer (
    customer_id   INTEGER PRIMARY KEY,
    first_name    TEXT NOT NULL,
    last_name     TEXT NOT NULL,
    phone         TEXT,
    email         TEXT
);

CREATE TABLE Salesperson (
    salesperson_id INTEGER PRIMARY KEY,
    first_name     TEXT NOT NULL,
    last_name      TEXT NOT NULL,
    hire_date      TEXT
);

CREATE TABLE Car (
    car_id    INTEGER PRIMARY KEY,
    vin       TEXT UNIQUE NOT NULL,
    make      TEXT NOT NULL,
    model     TEXT NOT NULL,
    year      INTEGER NOT NULL,
    is_new    INTEGER NOT NULL  -- 1 = new, 0 = used
);

CREATE TABLE Invoice (
    invoice_id     INTEGER PRIMARY KEY,
    invoice_date   TEXT NOT NULL,
    total_amount   REAL NOT NULL,
    customer_id    INTEGER NOT NULL,
    salesperson_id INTEGER NOT NULL,
    car_id         INTEGER NOT NULL,
    FOREIGN KEY (customer_id)    REFERENCES Customer(customer_id),
    FOREIGN KEY (salesperson_id) REFERENCES Salesperson(salesperson_id),
    FOREIGN KEY (car_id)         REFERENCES Car(car_id)
);

CREATE TABLE ServiceTicket (
    service_ticket_id INTEGER PRIMARY KEY,
    service_date      TEXT NOT NULL,
    description       TEXT,
    customer_id       INTEGER NOT NULL,
    car_id            INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (car_id)      REFERENCES Car(car_id)
);

CREATE TABLE Mechanic (
    mechanic_id  INTEGER PRIMARY KEY,
    first_name   TEXT NOT NULL,
    last_name    TEXT NOT NULL,
    specialization TEXT
);

CREATE TABLE ServiceTicketMechanic (
    service_ticket_id INTEGER NOT NULL,
    mechanic_id       INTEGER NOT NULL,
    hours_worked      REAL,
    work_notes        TEXT,
    PRIMARY KEY (service_ticket_id, mechanic_id),
    FOREIGN KEY (service_ticket_id) REFERENCES ServiceTicket(service_ticket_id),
    FOREIGN KEY (mechanic_id)       REFERENCES Mechanic(mechanic_id)
);









-- Customers
INSERT INTO Customer (customer_id, first_name, last_name, phone, email) VALUES
(1, 'Alice',  'Smith',  '555-1111', 'alice@example.com'),
(2, 'Bob',    'Jones',  '555-2222', 'bob@example.com'),
(3, 'Carol',  'Brown',  '555-3333', 'carol@example.com'),
(4, 'David',  'Lee',    '555-4444', 'david@example.com'),
(5, 'Emma',   'Davis',  '555-5555', 'emma@example.com');

-- Salespersons
INSERT INTO Salesperson (salesperson_id, first_name, last_name, hire_date) VALUES
(1, 'Sam',  'Taylor', '2020-01-10'),
(2, 'Nina', 'Clark',  '2021-03-05'),
(3, 'Omar', 'Hill',   '2019-07-20'),
(4, 'Lily', 'Young',  '2022-02-14'),
(5, 'Raj',  'Singh',  '2018-11-01');

-- Cars
INSERT INTO Car (car_id, vin, make, model, year, is_new) VALUES
(1, 'VIN0001', 'Toyota',   'Camry', 2023, 1),
(2, 'VIN0002', 'Honda',    'Civic', 2022, 1),
(3, 'VIN0003', 'Ford',     'F-150', 2020, 0),
(4, 'VIN0004', 'Tesla',    'Model 3', 2021, 0),
(5, 'VIN0005', 'Chevrolet','Malibu', 2019, 0);

-- Invoices (tie each invoice to one customer, salesperson, car)
INSERT INTO Invoice (invoice_id, invoice_date, total_amount, customer_id, salesperson_id, car_id) VALUES
(1, '2025-01-05', 30000.00, 1, 1, 1),
(2, '2025-01-06', 25000.00, 2, 2, 2),
(3, '2025-01-10', 42000.00, 3, 3, 4),
(4, '2025-01-12', 35000.00, 1, 2, 3),
(5, '2025-01-15', 18000.00, 4, 1, 5);

-- Mechanics
INSERT INTO Mechanic (mechanic_id, first_name, last_name, specialization) VALUES
(1, 'Mike',  'Adams',  'Engine'),
(2, 'Sara',  'Lopez',  'Electrical'),
(3, 'John',  'Nguyen', 'Brakes'),
(4, 'Tina',  'Cruz',   'Transmission'),
(5, 'Paul',  'Wong',   'General');

-- Service tickets (some for customers who bought cars, some for service-only)
INSERT INTO ServiceTicket (service_ticket_id, service_date, description, customer_id, car_id) VALUES
(1, '2025-02-01', 'Oil change',                 1, 1),
(2, '2025-02-02', 'Brake inspection',           2, 2),
(3, '2025-02-03', 'Battery replacement',        5, 5),
(4, '2025-02-04', 'Transmission service',       3, 4),
(5, '2025-02-05', 'Check engine light diagnosis', 4, 3);

-- Many-to-many between ServiceTicket and Mechanic
INSERT INTO ServiceTicketMechanic (service_ticket_id, mechanic_id, hours_worked, work_notes) VALUES
(1, 1, 1.0, 'Oil and filter changed'),
(1, 5, 0.5, 'General inspection'),
(2, 3, 2.0, 'Brake pads checked'),
(3, 2, 1.5, 'Electrical checks'),
(4, 4, 3.0, 'Transmission flush'),
(5, 1, 1.0, 'Initial diagnosis'),
(5, 2, 1.5, 'Sensor replacement');
