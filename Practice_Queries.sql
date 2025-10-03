CREATE DATABASE practice_queries;
GO

USE practice_queries;
GO

-- Create a new schema named 'practice_schema'
CREATE SCHEMA practice_schema;
GO

-- Create the main practice table inside the schema
CREATE TABLE practice_schema.employee_data (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender CHAR(1),
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE,
    resignation_date DATE NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    performance_rating INT,
    city VARCHAR(50),
    is_active BIT,
    bonus DECIMAL(10,2) NULL
);
GO

INSERT INTO practice_schema.employee_data (emp_id, first_name, last_name, gender, age, department, salary, joining_date, resignation_date, email, phone_number, performance_rating, city, is_active, bonus) VALUES
(1, 'John', 'Doe', 'M', 30, 'Sales', 60000.00, '2020-01-15', NULL, 'john.doe@example.com', '555-123-4567', 4, 'New York', 1, 5000.00),
(2, 'Jane', 'Smith', 'F', 28, 'Marketing', 55000.00, '2019-03-20', NULL, 'jane.smith@example.com', '555-987-6543', 5, 'Los Angeles', 1, 6000.00),
(3, 'Peter', 'Jones', 'M', 35, 'IT', 75000.00, '2018-07-01', '2020-05-10', 'peter.jones@example.com', '555-111-2222', 4, 'Chicago', 0, 7500.00),
(4, 'Alice', 'Brown', 'F', 32, 'HR', 62000.00, '2021-02-10', NULL, 'alice.brown@example.com', '555-333-4444', 3, 'Houston', 1, NULL),
(5, 'Robert', 'Davis', 'M', 40, 'Finance', 80000.00, '2017-05-25', '2022-06-16', 'robert.davis@example.com', '555-555-6666', 5, 'Phoenix', 0, 8000.00),
(6, 'Emily', 'Wilson', 'F', 26, 'Sales', 58000.00, '2022-08-01', NULL, 'emily.wilson@example.com', '555-777-8888', 4, 'Philadelphia', 1, 4500.00),
(7, 'Michael', 'Moore', 'M', 45, 'IT', 90000.00, '2016-11-11', NULL, 'michael.moore@example.com', '555-999-0000', 5, 'San Antonio', 1, 9000.00),
(8, 'Olivia', 'Taylor', 'F', 31, 'Marketing', 57000.00, '2020-04-01', '2024-04-01', 'olivia.taylor@example.com', '555-101-2020', 3, 'San Diego', 0, NULL),
(9, 'William', 'Anderson', 'M', 38, 'Finance', 78000.00, '2019-09-15', NULL, 'william.anderson@example.com', '555-303-4040', 4, 'Dallas', 1, 7800.00),
(10, 'Sophia', 'Thomas', 'F', 29, 'HR', 61000.00, '2021-06-01', NULL, 'sophia.thomas@example.com', '555-505-6060', 4, 'San Jose', 1, 5000.00),
(11, 'James', 'Jackson', 'M', 33, 'Sales', 63000.00, '2019-11-01', NULL, 'james.jackson@example.com', '555-707-8080', 4, 'Austin', 1, 5500.00),
(12, 'Ava', 'White', 'F', 27, 'Marketing', 56000.00, '2022-01-20', NULL, 'ava.white@example.com', '555-909-1010', 3, 'Jacksonville', 1, NULL),
(13, 'David', 'Harris', 'M', 42, 'IT', 85000.00, '2015-08-10', NULL, 'david.harris@example.com', '555-212-3232', 5, 'Fort Worth', 1, 8500.00),
(14, 'Isabella', 'Martin', 'F', 30, 'HR', 60000.00, '2020-09-01', NULL, 'isabella.martin@example.com', '555-434-5454', 4, 'Columbus', 1, 5000.00),
(15, 'Joseph', 'Garcia', 'M', 36, 'Finance', 77000.00, '2018-03-12', NULL, 'joseph.garcia@example.com', '555-656-7676', 4, 'Charlotte', 1, 7000.00),
(16, 'Mia', 'Rodriguez', 'F', 25, 'Sales', 54000.00, '2023-01-05', '2025-01-06', 'mia.rodriguez@example.com', '555-878-9898', 3, 'Indianapolis', 0, NULL),
(17, 'Daniel', 'Martinez', 'M', 39, 'Marketing', 68000.00, '2017-06-18', NULL, 'daniel.martinez@example.com', '555-090-1919', 5, 'Seattle', 1, 6800.00),
(18, 'Charlotte', 'Hernandez', 'F', 34, 'IT', 72000.00, '2019-02-14', NULL, 'charlotte.hernandez@example.com', '555-232-4343', 4, 'Denver', 1, 7200.00),
(19, 'Matthew', 'Lopez', 'M', 29, 'HR', 59000.00, '2021-08-22', NULL, 'matthew.lopez@example.com', '555-565-7878', 3, 'Washington', 1, NULL),
(20, 'Amelia', 'Gonzalez', 'F', 37, 'Finance', 79000.00, '2018-04-05', NULL, 'amelia.gonzalez@example.com', '555-919-2929', 5, 'Boston', 1, 7900.00),
(21, 'Ethan', 'Perez', 'M', 31, 'Sales', 61000.00, '2020-03-01', NULL, 'ethan.perez@example.com', '555-343-5656', 4, 'El Paso', 1, 5000.00),
(22, 'Harper', 'Sanchez', 'F', 26, 'Marketing', 53000.00, '2022-05-10', NULL, 'harper.sanchez@example.com', '555-787-9090', 3, 'Nashville', 1, NULL),
(23, 'Alexander', 'Ramirez', 'M', 41, 'IT', 88000.00, '2016-09-20', NULL, 'alexander.ramirez@example.com', '555-121-3434', 5, 'Detroit', 1, 8800.00),
(24, 'Evelyn', 'Flores', 'F', 33, 'HR', 63000.00, '2019-10-10', NULL, 'evelyn.flores@example.com', '555-565-7878', 4, 'Oklahoma City', 1, 5500.00),
(25, 'Lucas', 'Rivera', 'M', 35, 'Finance', 76000.00, '2018-01-01', NULL, 'lucas.rivera@example.com', '555-909-1212', 4, 'Portland', 1, 7000.00),
(26, 'Abigail', 'Cook', 'F', 28, 'Sales', 57000.00, '2021-04-15', NULL, 'abigail.cook@example.com', '555-343-5656', 4, 'Las Vegas', 1, 4800.00),
(27, 'Benjamin', 'Morgan', 'M', 40, 'Marketing', 70000.00, '2017-07-07', NULL, 'benjamin.morgan@example.com', '555-787-9090', 5, 'Louisville', 1, 7000.00),
(28, 'Elizabeth', 'Bell', 'F', 32, 'IT', 74000.00, '2019-01-25', '2023-11-19', 'elizabeth.bell@example.com', '555-121-3434', 4, 'Milwaukee', 0, 7400.00),
(29, 'Henry', 'Murphy', 'M', 27, 'HR', 58000.00, '2022-03-01', NULL, 'henry.murphy@example.com', '555-565-7878', 3, 'Memphis', 1, NULL),
(30, 'Sofia', 'Bailey', 'F', 36, 'Finance', 78000.00, '2018-06-01', NULL, 'sofia.bailey@example.com', '555-909-1212', 5, 'Baltimore', 1, 7800.00),
(31, 'Sebastian', 'Baker', 'M', 30, 'Sales', 60000.00, '2020-01-01', NULL, 'sebastian.baker@example.com', '555-111-2233', 4, 'Atlanta', 1, 5000.00),
(32, 'Ella', 'Adams', 'F', 29, 'Marketing', 55000.00, '2019-03-10', NULL, 'ella.adams@example.com', '555-444-5566', 3, 'Kansas City', 1, NULL),
(33, 'Jackson', 'Nelson', 'M', 34, 'IT', 75000.00, '2018-07-15', NULL, 'jackson.nelson@example.com', '555-777-8899', 5, 'Virginia Beach', 1, 7500.00),
(34, 'Grace', 'Hill', 'F', 31, 'HR', 62000.00, '2021-02-20', NULL, 'grace.hill@example.com', '555-000-1122', 4, 'Omaha', 1, 5200.00),
(35, 'Liam', 'Scott', 'M', 39, 'Finance', 80000.00, '2017-05-01', NULL, 'liam.scott@example.com', '555-333-4455', 5, 'Miami', 1, 8000.00),
(36, 'Chloe', 'Green', 'F', 26, 'Sales', 58000.00, '2022-08-15', NULL, 'chloe.green@example.com', '555-666-7788', 4, 'New Orleans', 1, 4500.00),
(37, 'Aiden', 'King', 'M', 44, 'IT', 90000.00, '2016-11-01', NULL, 'aiden.king@example.com', '555-999-0011', 5, 'Cleveland', 1, 9000.00),
(38, 'Lily', 'Wright', 'F', 30, 'Marketing', 57000.00, '2020-04-10', NULL, 'lily.wright@example.com', '555-222-3344', 3, 'Tampa', 1, NULL),
(39, 'Caleb', 'Lewis', 'M', 37, 'Finance', 78000.00, '2019-09-01', NULL, 'caleb.lewis@example.com', '555-555-6677', 4, 'St. Louis', 1, 7800.00),
(40, 'Zoe', 'Hall', 'F', 28, 'HR', 61000.00, '2021-06-10', NULL, 'zoe.hall@example.com', '555-888-9900', 4, 'Pittsburgh', 1, 5000.00),
(41, 'Noah', 'Young', 'M', 32, 'Sales', 63000.00, '2019-11-10', NULL, 'noah.young@example.com', '555-123-1234', 4, 'Cincinnati', 1, 5500.00),
(42, 'Layla', 'Allen', 'F', 27, 'Marketing', 56000.00, '2022-01-05', NULL, 'layla.allen@example.com', '555-456-4567', 3, 'Orlando', 1, NULL),
(43, 'Oliver', 'Clark', 'M', 41, 'IT', 85000.00, '2015-08-01', NULL, 'oliver.clark@example.com', '555-789-7890', 5, 'Sacramento', 1, 8500.00),
(44, 'Hannah', 'Baker', 'F', 30, 'HR', 60000.00, '2020-09-10', NULL, 'hannah.baker@example.com', '555-012-3456', 4, 'Kansas City', 1, 5000.00),
(45, 'Elijah', 'Adams', 'M', 35, 'Finance', 77000.00, '2018-03-01', NULL, 'elijah.adams@example.com', '555-345-6789', 4, 'Raleigh', 1, 7000.00),
(46, 'Aria', 'Nelson', 'F', 25, 'Sales', 54000.00, '2023-01-15', NULL, 'aria.nelson@example.com', '555-678-9012', 3, 'Minneapolis', 1, NULL),
(47, 'Logan', 'Hill', 'M', 38, 'Marketing', 68000.00, '2017-06-01', NULL, 'logan.hill@example.com', '555-901-2345', 5, 'Virginia Beach', 1, 6800.00),
(48, 'Scarlett', 'Scott', 'F', 33, 'IT', 72000.00, '2019-02-01', NULL, 'scarlett.scott@example.com', '555-234-5678', 4, 'Tampa', 1, 7200.00),
(49, 'Carter', 'Green', 'M', 29, 'HR', 59000.00, '2021-08-01', NULL, 'carter.green@example.com', '555-567-8901', 3, 'St. Louis', 1, NULL),
(50, 'Victoria', 'King', 'F', 36, 'Finance', 79000.00, '2018-04-15', NULL, 'victoria.king@example.com', '555-890-1234', 5, 'Pittsburgh', 1, 7900.00),
(51, 'Leo', 'Wright', 'M', 31, 'Sales', 61000.00, '2020-03-10', '2025-07-04', 'leo.wright@example.com', '555-112-2334', 4, 'Cincinnati', 0, 5000.00),
(52, 'Grace', 'Lewis', 'F', 26, 'Marketing', 53000.00, '2022-05-01', NULL, 'grace.lewis@example.com', '555-445-5667', 3, 'Orlando', 1, NULL),
(53, 'Jackson', 'Hall', 'M', 41, 'IT', 88000.00, '2016-09-01', NULL, 'jackson.hall@example.com', '555-778-8990', 5, 'Sacramento', 1, 8800.00),
(54, 'Penelope', 'Young', 'F', 33, 'HR', 63000.00, '2019-10-01', NULL, 'penelope.young@example.com', '555-001-1223', 4, 'Kansas City', 1, 5500.00),
(55, 'Gabriel', 'Allen', 'M', 35, 'Finance', 76000.00, '2018-01-10', NULL, 'gabriel.allen@example.com', '555-334-4556', 4, 'Raleigh', 1, 7000.00),
(56, 'Madison', 'Clark', 'F', 28, 'Sales', 57000.00, '2021-04-01', NULL, 'madison.clark@example.com', '555-667-7889', 4, 'Minneapolis', 1, 4800.00),
(57, 'Julian', 'Baker', 'M', 40, 'Marketing', 70000.00, '2017-07-01', NULL, 'julian.baker@example.com', '555-990-0112', 5, 'Virginia Beach', 1, 7000.00),
(58, 'Luna', 'Adams', 'F', 32, 'IT', 74000.00, '2019-01-01', NULL, 'luna.adams@example.com', '555-223-3445', 4, 'Tampa', 1, 7400.00),
(59, 'Ezra', 'Nelson', 'M', 27, 'HR', 58000.00, '2022-03-10', NULL, 'ezra.nelson@example.com', '555-556-6778', 3, 'St. Louis', 1, NULL),
(60, 'Stella', 'Hill', 'F', 36, 'Finance', 78000.00, '2018-06-10', NULL, 'stella.hill@example.com', '555-889-9001', 5, 'Pittsburgh', 1, 7800.00),
(61, 'Asher', 'Scott', 'M', 30, 'Sales', 60000.00, '2020-01-20', NULL, 'asher.scott@example.com', '555-111-2222', 4, 'New York', 1, 5000.00),
(62, 'Aurora', 'Green', 'F', 28, 'Marketing', 55000.00, '2019-03-01', NULL, 'aurora.green@example.com', '555-987-6543', 5, 'Los Angeles', 1, 6000.00),
(63, 'Milo', 'King', 'M', 35, 'IT', 75000.00, '2018-07-20', NULL, 'milo.king@example.com', '555-111-2222', 4, 'Chicago', 1, 7500.00),
(64, 'Hazel', 'Wright', 'F', 32, 'HR', 62000.00, '2021-02-01', NULL, 'hazel.wright@example.com', '555-333-4444', 3, 'Houston', 1, NULL),
(65, 'Silas', 'Lewis', 'M', 40, 'Finance', 80000.00, '2017-05-10', NULL, 'silas.lewis@example.com', '555-555-6666', 5, 'Phoenix', 1, 8000.00),
(66, 'Ruby', 'Hall', 'F', 26, 'Sales', 58000.00, '2022-08-05', NULL, 'ruby.hall@example.com', '555-777-8888', 4, 'Philadelphia', 1, 4500.00),
(67, 'Jasper', 'Young', 'M', 45, 'IT', 90000.00, '2016-11-05', NULL, 'jasper.young@example.com', '555-999-0000', 5, 'San Antonio', 1, 9000.00),
(68, 'Violet', 'Allen', 'F', 31, 'Marketing', 57000.00, '2020-04-05', NULL, 'violet.allen@example.com', '555-101-2020', 3, 'San Diego', 1, NULL),
(69, 'Finn', 'Clark', 'M', 38, 'Finance', 78000.00, '2019-09-05', NULL, 'finn.clark@example.com', '555-303-4040', 4, 'Dallas', 1, 7800.00),
(70, 'Willow', 'Baker', 'F', 29, 'HR', 61000.00, '2021-06-05', NULL, 'willow.baker@example.com', '555-505-6060', 4, 'San Jose', 1, 5000.00),
(71, 'Owen', 'Adams', 'M', 33, 'Sales', 63000.00, '2019-11-05', NULL, 'owen.adams@example.com', '555-707-8080', 4, 'Austin', 1, 5500.00),
(72, 'Cora', 'Nelson', 'F', 27, 'Marketing', 56000.00, '2022-01-10', NULL, 'cora.nelson@example.com', '555-909-1010', 3, 'Jacksonville', 1, NULL),
(73, 'Leo', 'Hill', 'M', 42, 'IT', 85000.00, '2015-08-05', NULL, 'leo.hill@example.com', '555-212-3232', 5, 'Fort Worth', 1, 8500.00),
(74, 'Maya', 'Scott', 'F', 30, 'HR', 60000.00, '2020-09-05', NULL, 'maya.scott@example.com', '555-434-5454', 4, 'Columbus', 1, 5000.00),
(75, 'Ezra', 'Green', 'M', 36, 'Finance', 77000.00, '2018-03-05', NULL, 'ezra.green@example.com', '555-656-7676', 4, 'Charlotte', 1, 7000.00),
(76, 'Nora', 'King', 'F', 25, 'Sales', 54000.00, '2023-01-10', NULL, 'nora.king@example.com', '555-878-9898', 3, 'Indianapolis', 1, NULL),
(77, 'Leo', 'Wright', 'M', 39, 'Marketing', 68000.00, '2017-06-05', NULL, 'leo.wright@example.com', '555-090-1919', 5, 'Seattle', 1, 6800.00),
(78, 'Isla', 'Lewis', 'F', 34, 'IT', 72000.00, '2019-02-05', NULL, 'isla.lewis@example.com', '555-232-4343', 4, 'Denver', 1, 7200.00),
(79, 'Kai', 'Hall', 'M', 29, 'HR', 59000.00, '2021-08-05', NULL, 'kai.hall@example.com', '555-565-7878', 3, 'Washington', 1, NULL),
(80, 'Elara', 'Young', 'F', 37, 'Finance', 79000.00, '2018-04-10', NULL, 'elara.young@example.com', '555-919-2929', 5, 'Boston', 1, 7900.00),
(81, 'Axel', 'Allen', 'M', 31, 'Sales', 61000.00, '2020-03-05', NULL, 'axel.allen@example.com', '555-343-5656', 4, 'El Paso', 1, 5000.00),
(82, 'Clara', 'Clark', 'F', 26, 'Marketing', 53000.00, '2022-05-05', NULL, 'clara.clark@example.com', '555-787-9090', 3, 'Nashville', 1, NULL),
(83, 'Ezra', 'Baker', 'M', 41, 'IT', 88000.00, '2016-09-05', NULL, 'ezra.baker@example.com', '555-121-3434', 5, 'Detroit', 1, 8800.00),
(84, 'Freya', 'Adams', 'F', 33, 'HR', 63000.00, '2019-10-05', NULL, 'freya.adams@example.com', '555-565-7878', 4, 'Oklahoma City', 1, 5500.00),
(85, 'Leo', 'Nelson', 'M', 35, 'Finance', 76000.00, '2018-01-05', NULL, 'leo.nelson@example.com', '555-909-1212', 4, 'Portland', 1, 7000.00),
(86, 'Ivy', 'Hill', 'F', 28, 'Sales', 57000.00, '2021-04-05', NULL, 'ivy.hill@example.com', '555-343-5656', 4, 'Las Vegas', 1, 4800.00),
(87, 'Max', 'Scott', 'M', 40, 'Marketing', 70000.00, '2017-07-05', '2024-09-30', 'max.scott@example.com', '555-787-9090', 5, 'Louisville', 0, 7000.00),
(88, 'Lena', 'Green', 'F', 32, 'IT', 74000.00, '2019-01-05', NULL, 'lena.green@example.com', '555-121-3434', 4, 'Milwaukee', 1, 7400.00),
(89, 'Leo', 'King', 'M', 27, 'HR', 58000.00, '2022-03-05', NULL, 'leo.king@example.com', '555-565-7878', 3, 'Memphis', 1, NULL),
(90, 'Zoe', 'Wright', 'F', 36, 'Finance', 78000.00, '2018-06-05', NULL, 'zoe.wright@example.com', '555-909-1212', 5, 'Baltimore', 1, 7800.00),
(91, 'Felix', 'Lewis', 'M', 30, 'Sales', 60000.00, '2020-01-25', NULL, 'felix.lewis@example.com', '555-111-2233', 4, 'Atlanta', 1, 5000.00),
(92, 'Chloe', 'Hall', 'F', 29, 'Marketing', 55000.00, '2019-03-15', NULL, 'chloe.hall@example.com', '555-444-5566', 3, 'Kansas City', 1, NULL),
(93, 'Oscar', 'Young', 'M', 34, 'IT', 75000.00, '2018-07-25', NULL, 'oscar.young@example.com', '555-777-8899', 5, 'Virginia Beach', 1, 7500.00),
(94, 'Ada', 'Allen', 'F', 31, 'HR', 62000.00, '2021-02-25', NULL, 'ada.allen@example.com', '555-000-1122', 4, 'Omaha', 1, 5200.00),
(95, 'Louis', 'Clark', 'M', 39, 'Finance', 80000.00, '2017-05-15', NULL, 'louis.clark@example.com', '555-333-4455', 5, 'Miami', 1, 8000.00),
(96, 'Eva', 'Baker', 'F', 26, 'Sales', 58000.00, '2022-08-20', NULL, 'eva.baker@example.com', '555-666-7788', 4, 'New Orleans', 1, 4500.00),
(97, 'Leo', 'Adams', 'M', 44, 'IT', 90000.00, '2016-11-10', NULL, 'leo.adams@example.com', '555-999-0011', 5, 'Cleveland', 1, 9000.00),
(98, 'Iris', 'Nelson', 'F', 30, 'Marketing', 57000.00, '2020-04-15', NULL, 'iris.nelson@example.com', '555-222-3344', 3, 'Tampa', 1, NULL),
(99, 'Ezra', 'Hill', 'M', 37, 'Finance', 78000.00, '2019-09-10', NULL, 'ezra.hill@example.com', '555-555-6677', 4, 'St. Louis', 1, 7800.00),
(100, 'Lena', 'Scott', 'F', 28, 'HR', 61000.00, '2021-06-15', NULL, 'lena.scott@example.com', '555-888-9900', 4, 'Pittsburgh', 1, 5000.00),
(101, 'Adam', 'Green', 'M', 32, 'Sales', 63000.00, '2019-11-15', NULL, 'adam.green@example.com', '555-123-1234', 4, 'Cincinnati', 1, 5500.00),
(102, 'Bella', 'King', 'F', 27, 'Marketing', 56000.00, '2022-01-15', NULL, 'bella.king@example.com', '555-456-4567', 3, 'Orlando', 1, NULL),
(103, 'Cole', 'Wright', 'M', 41, 'IT', 85000.00, '2015-08-15', NULL, 'cole.wright@example.com', '555-789-7890', 5, 'Sacramento', 1, 8500.00),
(104, 'Daisy', 'Lewis', 'F', 30, 'HR', 60000.00, '2020-09-15', '2022-08-19', 'daisy.lewis@example.com', '555-012-3456', 4, 'Kansas City', 0, 5000.00),
(105, 'Evan', 'Hall', 'M', 35, 'Finance', 77000.00, '2018-03-15', NULL, 'evan.hall@example.com', '555-345-6789', 4, 'Raleigh', 1, 7000.00),
(106, 'Fiona', 'Young', 'F', 25, 'Sales', 54000.00, '2023-01-20', NULL, 'fiona.young@example.com', '555-678-9012', 3, 'Minneapolis', 1, NULL),
(107, 'Gavin', 'Allen', 'M', 38, 'Marketing', 68000.00, '2017-06-10', NULL, 'gavin.allen@example.com', '555-901-2345', 5, 'Virginia Beach', 1, 6800.00),
(108, 'Holly', 'Clark', 'F', 33, 'IT', 72000.00, '2019-02-10', NULL, 'holly.clark@example.com', '555-234-5678', 4, 'Tampa', 1, 7200.00),
(109, 'Ivan', 'Baker', 'M', 29, 'HR', 59000.00, '2021-08-10', NULL, 'ivan.baker@example.com', '555-567-8901', 3, 'St. Louis', 1, NULL),
(110, 'Julia', 'Adams', 'F', 37, 'Finance', 79000.00, '2018-04-20', '2019-03-04', 'julia.adams@example.com', '555-890-1234', 5, 'Boston', 0, 7900.00),
(111, 'Kyle', 'Nelson', 'M', 31, 'Sales', 61000.00, '2020-03-15', NULL, 'kyle.nelson@example.com', '555-343-5656', 4, 'El Paso', 1, 5000.00),
(112, 'Lana', 'Hill', 'F', 26, 'Marketing', 53000.00, '2022-05-15', NULL, 'lana.hill@example.com', '555-787-9090', 3, 'Nashville', 1, NULL),
(113, 'Mark', 'Scott', 'M', 41, 'IT', 88000.00, '2016-09-10', NULL, 'mark.scott@example.com', '555-121-3434', 5, 'Detroit', 1, 8800.00),
(114, 'Nadia', 'Green', 'F', 33, 'HR', 63000.00, '2019-10-10', NULL, 'nadia.green@example.com', '555-565-7878', 4, 'Oklahoma City', 1, 5500.00),
(115, 'Omar', 'King', 'M', 35, 'Finance', 76000.00, '2018-01-10', NULL, 'omar.king@example.com', '555-909-1212', 4, 'Portland', 1, 7000.00),
(116, 'Penny', 'Wright', 'F', 28, 'Sales', 57000.00, '2021-04-10', '2025-01-01', 'penny.wright@example.com', '555-343-5656', 4, 'Las Vegas', 0, 4800.00),
(117, 'Quinn', 'Lewis', 'M', 40, 'Marketing', 70000.00, '2017-07-10', NULL, 'quinn.lewis@example.com', '555-787-9090', 5, 'Louisville', 1, 7000.00),
(118, 'Rose', 'Hall', 'F', 32, 'IT', 74000.00, '2019-01-10', NULL, 'rose.hall@example.com', '555-121-3434', 4, 'Milwaukee', 1, 7400.00),
(119, 'Sam', 'Young', 'M', 27, 'HR', 58000.00, '2022-03-10', NULL, 'sam.young@example.com', '555-565-7878', 3, 'Memphis', 1, NULL),
(120, 'Tina', 'Allen', 'F', 36, 'Finance', 78000.00, '2018-06-10', NULL, 'tina.allen@example.com', '555-909-1212', 5, 'Baltimore', 1, 7800.00);
GO


SELECT * FROM practice_schema.employee_data;

USE practice_queries;
GO

-- DISTINCT

SELECT DISTINCT department FROM practice_schema.employee_data;

SELECT DISTINCT CITY FROM practice_schema.employee_data;

SELECT DISTINCT performance_rating FROM practice_schema.employee_data;

SELECT DISTINCT gender FROM practice_schema.employee_data;

SELECT DISTINCT first_name FROM practice_schema.employee_data;

SELECT DISTINCT joining_date FROM practice_schema.employee_data;

SELECT DISTINCT department,city FROM practice_schema.employee_data;

SELECT COUNT(DISTINCT phone_number) AS distinct_numbers FROM practice_schema.employee_data;

SELECT DISTINCT bonus FROM practice_schema.employee_data;

-- ORDER BY

SELECT emp_id,salary 
FROM practice_schema.employee_data
ORDER BY salary DESC;

SELECT emp_id,age 
FROM practice_schema.employee_data
ORDER BY age;

SELECT emp_id,department,salary 
FROM practice_schema.employee_data
ORDER BY department ASC,salary DESC;

SELECT TOP 20 emp_id,first_name,salary
FROM practice_schema.employee_data
ORDER BY salary DESC;

SELECT emp_id,first_name,last_name,joining_date
FROM practice_schema.employee_data
ORDER BY joining_date;

SELECT emp_id,first_name,last_name
FROM practice_schema.employee_data
ORDER BY last_name;

SELECT emp_id,performance_rating
FROM practice_schema.employee_data
ORDER BY performance_rating DESC;

-- TOP/OFFSET FETCH

SELECT TOP 5* 
FROM practice_schema.employee_data
ORDER BY salary DESC;

SELECT emp_id,age 
FROM practice_schema.employee_data
ORDER BY age
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY;

SELECT emp_id,first_name,last_name,age 
FROM practice_schema.employee_data
ORDER BY age
OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;

SELECT TOP 15 emp_id,first_name,last_name,salary 
FROM practice_schema.employee_data
ORDER BY salary;

-- COMPARISION & LOGICAL OPERATORS 

SELECT emp_id,first_name,last_name,salary 
FROM practice_schema.employee_data
WHERE salary>50000 ORDER BY salary;

SELECT emp_id,first_name,last_name,age, performance_rating
FROM practice_schema.employee_data
WHERE age < 30 AND performance_rating > 3
ORDER BY age;

SELECT emp_id,first_name,last_name,bonus
FROM practice_schema.employee_data
WHERE bonus IS NULL or bonus = 0;

SELECT emp_id,first_name,last_name,department,city
FROM practice_schema.employee_data
WHERE city != 'NEW YORK' AND department = 'Sales'
ORDER BY city;

SELECT emp_id,first_name,last_name,age
FROM practice_schema.employee_data
WHERE age >= 25 AND age <= 35
ORDER BY age;

SELECT emp_id,first_name,last_name,salary
FROM practice_schema.employee_data
WHERE salary IS NULL;

SELECT emp_id,first_name,last_name,bonus
FROM practice_schema.employee_data
WHERE bonus IS NOT NULL;

SELECT emp_id,first_name,last_name,joining_date
FROM practice_schema.employee_data
WHERE joining_date >= '2020-01-15'

SELECT emp_id,first_name,last_name,salary,bonus
FROM practice_schema.employee_data
WHERE salary = bonus;

USE practice_queries;
GO

-- WHERE FILTER

SELECT emp_id,first_name,last_name,department
FROM practice_schema.employee_data
WHERE department = 'Sales';

SELECT emp_id,first_name,last_name,department
FROM practice_schema.employee_data
WHERE department NOT IN ('IT')
ORDER BY department;

 --LIKE OPERATOR

SELECT emp_id,first_name,last_name
FROM practice_schema.employee_data
WHERE first_name LIKE 'j%' ORDER BY first_name;

SELECT emp_id,first_name,last_name
FROM practice_schema.employee_data
WHERE last_name LIKE '%son' ORDER BY last_name;

SELECT emp_id,first_name,last_name,email
FROM practice_schema.employee_data
WHERE email LIKE '%gmail%' ORDER BY email;

SELECT emp_id,first_name,last_name,email
FROM practice_schema.employee_data
WHERE email LIKE '%@example.com%' ORDER BY email;

SELECT emp_id,first_name,last_name
FROM practice_schema.employee_data
WHERE first_name LIKE '_a%' ORDER BY first_name;

-- BETWEEN OPERATOR

SELECT emp_id,first_name,last_name,age
FROM practice_schema.employee_data
WHERE age BETWEEN 30 AND 40 
ORDER BY age;

SELECT emp_id,first_name,last_name,department,age
FROM practice_schema.employee_data
WHERE age BETWEEN 25 AND 30 AND department IN ('Sales')
ORDER BY age; 

-- IN OPERATOR

SELECT emp_id,first_name,last_name,department
FROM practice_schema.employee_data
WHERE department IN ('IT','Finance','HR')
ORDER BY department;

SELECT emp_id,first_name,last_name,joining_date
FROM practice_schema.employee_data
WHERE YEAR(joining_date) IN ('2020','2021','2022') ORDER BY YEAR(joining_date);

-- IS NULL & IS NOT NULL

SELECT emp_id,first_name,last_name,bonus
FROM practice_schema.employee_data
WHERE bonus IS NULL;

SELECT emp_id,first_name,last_name,bonus
FROM practice_schema.employee_data
WHERE bonus IS NOT NULL
ORDER BY bonus;

-- AS KEYWORD
SELECT emp_id,first_name+' '+last_name AS Full_Name
FROM practice_schema.employee_data

-- CASE WHEN

SELECT emp_id,first_name,last_name,gender, 
CASE gender 
	WHEN 'M' THEN 'MALE'
	WHEN 'F' THEN 'FEMALE'
END AS Full_Gender_Name
FROM practice_schema.employee_data;

SELECT emp_id,first_name,last_name,gender, 
CASE  
	WHEN gender = 'M' THEN 'MALE'
	WHEN gender = 'F' THEN 'FEMALE'
END AS Full_Gender_Name
FROM practice_schema.employee_data;

SELECT emp_id,first_name,last_name,is_active,
CASE is_active
	WHEN 1 THEN 'ACTIVE'
	ELSE 'RESIGNED'
	END AS status
FROM practice_schema.employee_data;

SELECT emp_id, first_name, last_name, is_active,
CASE is_active
	WHEN 1 THEN 'ACTIVE'
    ELSE 'RESIGNED'
END AS status
FROM practice_schema.employee_data
WHERE 
    CASE is_active
        WHEN 1 THEN 'ACTIVE'
        ELSE 'RESIGNED'
    END = 'RESIGNED';

SELECT emp_id,first_name,last_name,salary,
CASE 
	WHEN salary > 70000 THEN 'HIGH'
	WHEN salary BETWEEN 60000 AND 70000 THEN 'MEDIUM'
	ELSE 'LOW'
	END AS INCOME_LEVEL
FROM practice_schema.employee_data
ORDER BY salary DESC;

-- STRING FUNCTIONS

SELECT first_name,LEN(first_name) AS FirstName_Length FROM practice_schema.employee_data;

SELECT first_name+' '+last_name from practice_schema.employee_data;

SELECT UPPER(CONCAT(first_name,',',last_name)) AS Upper_FullName FROM practice_schema.employee_data;

SELECT last_name,LEFT(last_name,3) AS First_3 FROM practice_schema.employee_data;

SELECT REVERSE(first_name) AS Reversed_Name FROM practice_schema.employee_data;

SELECT first_name,REPLACE(first_name,'a','@') Replaced_Name FROM practice_schema.employee_data;

SELECT phone_number,RIGHT(phone_number, 4) AS last_4_digits FROM practice_schema.employee_data;

SELECT UPPER(last_name) AS last_name_upper, LOWER(city) AS city_lower FROM practice_schema.employee_data;

SELECT TRIM(email) AS trimmed_email FROM practice_schema.employee_data;

SELECT SUBSTRING(email, CHARINDEX('@', email) + 1, LEN(email)) AS email_domain FROM practice_schema.employee_data;

SELECT first_name FROM practice_schema.employee_data WHERE first_name LIKE '%n';

SELECT emp_id, CHARINDEX('9',emp_id) AS at_position FROM practice_schema.employee_data;

SELECT RIGHT(email, LEN(email) - CHARINDEX('@', email)) AS email_domain FROM practice_schema.employee_data;

SELECT CONCAT(UPPER(LEFT(first_name, 1)),'',UPPER(LEFT(last_name, 1))) AS initials FROM practice_schema.employee_data;

USE practice_queries;

-- AGGREGATE FUNCTIONS 

SELECT COUNT(*) FROM practice_schema.employee_data;

SELECT SUM(emp_id) AS Total_Employees 
FROM practice_schema.employee_data;

SELECT AVG(salary) AS Average_Salary
FROM practice_schema.employee_data;

SELECT MAX(salary) AS maximum_salary,MIN(salary) AS minimum_salary
FROM practice_schema.employee_data;

SELECT  gender,AVG(age) as Average_Age
FROM practice_schema.employee_data
GROUP BY gender;

SELECT department,AVG(performance_rating) as Average_Rating
FROM practice_schema.employee_data
GROUP BY department
HAVING department = 'IT';  -- THIS IS OKAY FOR THIS QUERY BUT HAVING SHOULD USE MAXIMUM FOR AGGREGATE VALUES NOT FOR DIMENSIONAL VALUES

SELECT department, AVG(performance_rating) AS Average_Rating
FROM practice_schema.employee_data
WHERE department = 'IT'   -- BETTER TO USE WHERE BEFORE GROUPBY SUCH THAT DIMENSIONAL COLS ARE GIVEN CORRECT VALUES 
GROUP BY department;

SELECT gender, department, AVG(performance_rating) AS avg_rating
FROM practice_schema.employee_data
WHERE gender = 'M'     -- Filter rows (dimension)
GROUP BY gender, department
HAVING AVG(performance_rating) > 4;   -- Filter aggregated groups

SELECT emp_id, first_name, last_name, YEAR(joining_date) AS joining_year
FROM practice_schema.employee_data
ORDER BY joining_year;

-- GROUP BY & HAVING

SELECT department,COUNT(emp_id) AS No_of_Employees
FROM practice_schema.employee_data
GROUP BY department;

SELECT department,COUNT(emp_id) N
FROM practice_schema.employee_data
GROUP BY department
HAVING COUNT(emp_id) > 5

SELECT department,COUNT(emp_id) AS Not_Resigned
FROM practice_schema.employee_data
WHERE resignation_date IS NULL
GROUP BY department;

USE practice_queries;
GO

-- DATE FUNCTIONS 
SELECT GETDATE();

SELECT CAST(GETDATE() AS DATE) AS CURREN_DATE;

SELECT emp_id,DATEDIFF(DAY,joining_date,GETDATE()) AS No_of_Days_joined 
FROM practice_schema.employee_data;

SELECT  emp_id, DATEDIFF(MONTH,joining_date,GETDATE()) AS No_of_Months_since_joined
FROM practice_schema.employee_data;

SELECT  emp_id,joining_date,
DATEADD(YEAR,1,joining_date) AS Add_1_Year
FROM practice_schema.employee_data;

SELECT  emp_id,joining_date,
DATEADD(DAY,-30,joining_date) AS Subtract_30_days
FROM practice_schema.employee_data;

SELECT emp_id,YEAR(joining_date) AS joined_2021
FROM practice_schema.employee_data
WHERE YEAR(joining_date) = 2021;

SELECT emp_id,YEAR(joining_date) AS This_Year_Joined
FROM practice_schema.employee_data
WHERE YEAR(joining_date) = YEAR(GETDATE());

SELECT 
	emp_id,
	MONTH(joining_date) AS Joined_Month,
	YEAR(joining_date) AS Joined_Year
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	DATENAME(MONTH,joining_date) AS joining_Month,
	DATEPART(YEAR,joining_date) AS joining_Year,
	DATENAME(WEEKDAY,joining_date) AS joiningDay
FROM practice_schema.employee_data;

SELECT emp_id,YEAR(joining_date) AS This_Year_Joined
FROM practice_schema.employee_data
WHERE YEAR(joining_date) < 2015;

SELECT emp_id,joining_date
FROM practice_schema.employee_data
WHERE DATEDIFF(YEAR,joining_date,GETDATE()) = 10;

SELECT emp_id,joining_date,
CASE 
	WHEN YEAR(joining_date) = YEAR(GETDATE()) THEN 'Joined_This_Year'
	WHEN YEAR(joining_date) = YEAR(GETDATE()) - 1 THEN 'Joined_Last_Year'
	WHEN YEAR(joining_date) = YEAR(GETDATE()) - 2 THEN 'Joined_2_Years_Ago'
END AS Joined_Year
FROM practice_schema.employee_data
WHERE YEAR(joining_date) >= YEAR(GETDATE()) - 2;

SELECT emp_id,joining_date,
DATEADD(MONTH,6,joining_date) AS Bonus_Date
FROM practice_schema.employee_data;

SELECT emp_id, joining_date, 
DATEPART(QUARTER, joining_date) AS joining_quarter
FROM practice_schema.employee_data;


-- NULL FUNCTIONS 

SELECT emp_id,bonus
FROM practice_schema.employee_data
WHERE bonus IS NULL;

SELECT emp_id,CAST(COALESCE(bonus,0) AS INT) AS No_Bonus
FROM practice_schema.employee_data
WHERE bonus IS NULL;

SELECT emp_id,
       COALESCE(CAST(resignation_date AS VARCHAR(10)), 'ACTIVE') AS status
FROM practice_schema.employee_data


SELECT emp_id,
       COALESCE(bonus, salary) AS bonus_or_salary
FROM practice_schema.employee_data;

SELECT COUNT(*)
FROM practice_schema.employee_data
WHERE resignation_date IS NULL;

SELECT COALESCE(phone_number, 'NOT PROVIDED') AS No_Phno
FROM practice_schema.employee_data
WHERE phone_number IS NULL;

SELECT 
    SUM(CASE WHEN phone_number IS NULL THEN 1 ELSE 0 END) AS NullPhoneCount,
    SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS NullEmailCount
FROM practice_schema.employee_data
WHERE resignation_date IS NOT NULL;

SELECT 
    bonus,
    salary,
    NULLIF(bonus, salary) AS NullIfResult
FROM practice_schema.employee_data;

-- WINDOWS FUNCTIONS 

-- AGGREGATE FUNCTIONS 
SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	AVG(salary) OVER() AS Average_Salary
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	SUM(salary) OVER(PARTITION BY department) AS Dept_Total   -- Outside Order By Affects the complete table
FROM practice_schema.employee_data
ORDER BY department,salary;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	SUM(salary) OVER(PARTITION BY department ORDER BY department,salary) AS Dept_Total  -- Inside Order By Affects the Window 
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	MAX(salary) OVER(PARTITION BY department) Max_Salary_of_dept
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	city,
	salary,
	MIN(salary) OVER(PARTITION BY city) Min_salary_of_city
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    city,
    salary,
    MIN(salary) OVER (PARTITION BY city) AS Min_salary_of_city,
    salary - MIN(salary) OVER (PARTITION BY city) AS Salary_vs_Min_diff
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    department,
    salary,
    salary - AVG(salary) OVER (PARTITION BY department) AS Salary_vs_AvgSalary_diff
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    bonus,
	SUM(bonus) OVER() AS Total_Bonus
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
	department,
	SUM(salary) OVER(PARTITION BY department) Total_DeptSalary,
	COUNT(*) OVER(PARTITION BY department) Total_DeptEmployees
FROM practice_schema.employee_data;

SELECT
    emp_id,
    first_name,
    last_name,
    department,
	gender,
	salary,
	bonus,
	SUM(salary) OVER(PARTITION BY gender),
	SUM(bonus) OVER(PARTITION BY gender)
FROM practice_schema.employee_data;

SELECT
    emp_id,
    first_name,
    last_name,
    salary,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary) OVER () AS Median_Salary,          -- PERCENTILE_CONT HELPFUL FOR EXACT MEDIAN ,QUARTILE,3RD QUARTILE
	PERCENTILE_DISC(0.4) WITHIN GROUP (ORDER BY salary) OVER () AS percentile_40		   -- percentile_disc HELPFUL FOR OTHER PERCENTILES EXCEPT MEDIAN IF THE ROWS ARE EVEN IN NUMBER BUT FOR ODD IT IS OKAY
FROM practice_schema.employee_data;


SELECT 
    emp_id,
    first_name,
    last_name,
    city,
    salary,
    SUM(salary) OVER (PARTITION BY city) AS City_Total_Salary,
    ROUND((salary * 100) / SUM(salary) OVER (PARTITION BY city),2) AS Salary_Percentage_Of_City,  -- (salary/total salary)*100 or (salary*100)/total salary
	CAST(ROUND((salary * 100) / SUM(salary) OVER (PARTITION BY city), 2) AS DECIMAL(10, 2)) AS Salary_Percentage_Of_City
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	YEAR(joining_date) AS joining_year,
	SUM(salary) OVER(PARTITION BY YEAR(joining_date)) AS total_salary_same_year
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	bonus,
	MAX(bonus) OVER(PARTITION BY department) AS Dept_highest_bonus
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	salary*100 / SUM(salary) OVER (PARTITION BY department) AS Salary_Percentage_of_Dept
FROM practice_schema.employee_data;
-- (salary/SUM(salary))*100 OVER(PARTITION BY department) AS percentage_of_Dept_salary 
-- won't work because after sum() over() should come then only window will come other wise won't.

SELECT
    emp_id,
    first_name,
    last_name,
    performance_rating,
    bonus,
    SUM(bonus) OVER (PARTITION BY performance_rating) AS Total_Bonus_By_Rating
FROM practice_schema.employee_data;

--SELECT 
--	emp_id,
--	first_name,
--	last_name,
--	city,
--	salary,
--	AVG(salary) OVER(PARTITION BY city) Avg_Salary_By_City
--FROM practice_schema.employee_data
--WHERE salary > AVG(salary) OVER(PARTITION BY city);              
--((((THIS CODE WON'T WORK BECAUSE "WHERE" CAN'T BE USED AFTER WINDOW FUNCTION IS CREATED BUT BEFORE WINDOW FUNCTION CAN BE USED))))



WITH SalaryAvg AS (
    SELECT 
        emp_id,
        first_name,
        last_name,
        city,
        salary,
        AVG(salary) OVER (PARTITION BY city) AS Avg_Salary_By_City
    FROM practice_schema.employee_data
)
SELECT *
FROM SalaryAvg
WHERE salary > Avg_Salary_By_City;

SELECT 
    emp_id,
    first_name,
    last_name,
    resignation_date,
    salary,
    SUM(salary) OVER (PARTITION BY YEAR(resignation_date), MONTH(resignation_date)) AS Total_Salary_Same_Resign_Month
FROM practice_schema.employee_data
WHERE resignation_date IS NOT NULL;


WITH Avg_bonus AS (
	SELECT 
		emp_id,
		first_name,
		last_name,
		department,
		bonus,
		AVG(bonus) OVER(PARTITION BY department) AS Avg_Dept_bonus
	FROM practice_schema.employee_data
) 
SELECT * FROM Avg_bonus
WHERE bonus > Avg_Dept_bonus;


-- RANKING FUNCTIONS

USE practice_queries;
GO

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	ROW_NUMBER() OVER (ORDER BY salary DESC) AS Salary_Row_Rank,
	RANK() OVER(ORDER BY salary DESC) AS salary_Rank,
	DENSE_RANK() OVER(ORDER BY salary DESC) AS Salary_Perfect_Rank
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	city,
	age,
	DENSE_RANK() OVER(PARTITION BY city ORDER BY age) AS CityWise_AgeRank
FROM practice_schema.employee_data;

WITH rnk AS(SELECT 
	emp_id,
	first_name,
	last_name,
	department,salary,
	DENSE_RANK() OVER(PARTITION BY department ORDER BY salary) AS Rnnk
FROM practice_schema.employee_data)
SELECT * FROM rnk
WHERE Rnnk=1;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	NTILE(4) OVER(ORDER BY Salary DESC) AS Salary_Quartiles
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    age,
    NTILE(3) OVER (ORDER BY age) AS Age_Group
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	performance_rating,
	DENSE_RANK() OVER(PARTITION BY department ORDER BY performance_rating DESC) AS rnk
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	bonus,
	performance_rating,
	DENSE_RANK() OVER(PARTITION BY performance_rating ORDER BY bonus DESC)AS bonus_rank
FROM practice_schema.employee_data
WHERE bonus IS NOT NULL;

WITH oldest AS (SELECT 
	emp_id,
	first_name,
	last_name,
	age,
	city,
	DENSE_RANK() OVER(PARTITION BY city ORDER BY AGE DESC) AS rnk
FROM practice_schema.employee_data)
SELECT * FROM oldest
WHERE rnk<=2;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	bonus,
	salary+bonus AS total_salary,
	RANK() OVER(ORDER BY salary+bonus DESC) AS rnk
FROM practice_schema.employee_data;

WITH second_highest AS(SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	DENSE_RANK() OVER(PARTITION BY department ORDER BY salary) as rnk
FROM practice_schema.employee_data)
SELECT * FROM second_highest
WHERE rnk=2;

USE practice_queries;
GO

-- LAG,LEAD AND VALUE FUNCTIONS 

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	LAG(salary,1) OVER(ORDER BY salary) AS Previous_person_salary
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	LEAD(salary,1) OVER(ORDER BY emp_id) AS Previous_person_salary
FROM practice_schema.employee_data;

WITH CTE AS(SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	LAG(salary,1) OVER(ORDER BY salary) AS Previous_person_salary
FROM practice_schema.employee_data)
SELECT * FROM CTE
WHERE salary > Previous_person_salary;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	bonus,
	LEAD(bonus,1) OVER(PARTITION BY department ORDER BY emp_id) AS Next_employee_bonus
FROM practice_schema.employee_data;

WITH CTE AS (SELECT 
	emp_id,
	first_name,
	last_name,
	joining_date,
	age,
	LAG(age,1) OVER(ORDER BY joining_date) Previous_employee_age
FROM practice_schema.employee_data)
SELECT * FROM CTE
WHERE age > Previous_employee_age;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	FIRST_VALUE(salary) OVER(PARTITION BY department ORDER BY emp_id) 
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	LAST_VALUE(salary) OVER(PARTITION BY department ORDER BY emp_id) 
FROM practice_schema.employee_data;

WITH CTE AS (SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	FIRST_VALUE(salary) OVER(PARTITION BY department ORDER BY emp_id) AS First_salary_dept
FROM practice_schema.employee_data)
SELECT * FROM CTE
WHERE salary = First_salary_dept;

WITH CTE AS(SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	resignation_date,
	LAG(resignation_date,1) OVER(ORDER BY resignation_date) AS previous_employee_resignation_date
FROM practice_schema.employee_data)
SELECT *,DATEDIFF(DAY,previous_employee_resignation_date,resignation_date) AS days_diff
FROM CTE
WHERE resignation_date IS NOT NULL;

WITH CTE AS(SELECT 
	emp_id,
	first_name,
	last_name,
	salary
FROM practice_schema.employee_data
ORDER BY emp_id DESC,salary DESC
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY)
SELECT * FROM CTE
WHERE SALARY = (SELECT MAX(salary) FROM CTE);


SELECT 
	emp_id,
	first_name,
	last_name,
	joining_date,
	department,
	FIRST_VALUE(joining_date) OVER(PARTITION BY department ORDER BY joining_date) AS jjj
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	city,
	age,
	LAG(age,1) OVER(PARTITION BY city ORDER BY emp_id) AS Previous_employee_age
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	bonus,
	LEAD(bonus,1) OVER(PARTITION BY department ORDER BY emp_id) Next_emp_bonus,
	bonus - LEAD(bonus,1) OVER(PARTITION BY department ORDER BY emp_id) bonus_diff_with_next_emp
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    salary,
    LEAD(salary, 1) OVER(ORDER BY salary) AS next_salary,
    LEAD(salary, 2) OVER(ORDER BY salary) AS next_2nd_salary
FROM practice_schema.employee_data;


USE practice_queries;
GO
  -- RUNNING TOTALS and MOVING AVERAGES
SELECT 
	emp_id,
	first_name,last_name,
	joining_date,
	salary,
	SUM(salary) OVER(ORDER BY joining_date) AS Running_Total
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	SUM(salary) OVER(PARTITION BY department ORDER BY salary) dept_Running_Total
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    department,
    salary,
    SUM(salary) OVER(
        PARTITION BY department 
        ORDER BY salary 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS dept_Running_Total
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    salary,
	AVG(salary) OVER() Cumulative_Avg_Salary,
	AVG(salary) OVER(ORDER BY emp_id) Cumulative_Running_AvgSalary
FROM practice_schema.employee_data;

SELECT
    emp_id,
    first_name,
    last_name,
    salary,
    AVG(salary) OVER(
        ORDER BY emp_id
        ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
    ) AS moving_avg_2_rows
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	bonus,
	salary,
	AVG(bonus) OVER(ORDER BY salary ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS bouns_Avg_of_last3rows
FROM practice_schema.employee_data;

SELECT 
    emp_id,
    first_name,
    last_name,
    department,
    bonus,
    SUM(bonus) OVER (
        PARTITION BY department 
        ORDER BY emp_id ASC 
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
    ) AS dept_bonus_forward_sum
FROM practice_schema.employee_data
WHERE bonus IS NOT NULL;  

SELECT 
	emp_id,
	salary,
	SUM(salary) OVER(ORDER BY emp_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Running_salary
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	salary,
	SUM(salary) OVER(ORDER BY emp_id ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) AS Running_salary
FROM practice_schema.employee_data; -- ORDER IS CHANGES DUE TO 'ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING'


WITH EmpWithDeptAvg AS (
    SELECT emp_id,
           first_name,
           last_name,
           department,
           salary,
           AVG(salary) OVER (PARTITION BY department) AS DeptAvgSalary
    FROM practice_schema.employee_data
)
SELECT emp_id,
       first_name,
       last_name,
       department,
       salary,
       DeptAvgSalary
FROM EmpWithDeptAvg
WHERE salary > DeptAvgSalary;


WITH CTE AS (SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	salary,
	AVG(salary) OVER(PARTITION BY department) AS Dept_AVG_salary
FROM practice_schema.employee_data)
SELECT * FROM CTE
WHERE salary>Dept_AVG_salary;


SELECT 
	emp_id
	first_name,
	last_name,
	resignation_date,
	CASE 
		WHEN resignation_date is null then 'ACTIVE'
		ELSE 'RESIGNED'
	END AS Status
FROM practice_schema.employee_data;

SELECT 
	emp_id
	first_name,
	last_name,
	gender,
	age
FROM practice_schema.employee_data
WHERE gender = 'F' and age>30;

SELECT 
	emp_id,
	first_name,
	last_name,
	resignation_date
FROM practice_schema.employee_data
WHERE resignation_date IS NOT NULL AND resignation_date<'2023-01-01';

SELECT 
	emp_id
	first_name,
	last_name,
	bonus,
	salary,
	salary*0.1 AS salary_10_percent
FROM practice_schema.employee_data
WHERE bonus>salary*0.1;

SELECT 
	emp_id,
	first_name,
	last_name,
	city
FROM practice_schema.employee_data
WHERE city IN('New York', 'Chicago', 'Dallas');

SELECT 
	emp_id,
	first_name,
	last_name,
	department
FROM practice_schema.employee_data
WHERE department<>'HR';

SELECT 
	TOP 10 emp_id,
	first_name,
	last_name,
	salary
FROM practice_schema.employee_data
ORDER BY SALARY DESC;

SELECT 
	emp_id,
	first_name,
	last_name	
FROM practice_schema.employee_data
ORDER BY emp_id
OFFSET 5 ROWS FETCH NEXT 20 ROWS ONLY;

SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	age
FROM practice_schema.employee_data
ORDER BY department ASC,age DESC;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	ROW_NUMBER() OVER(ORDER BY salary DESC) AS Rank_employees_by_salary
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	DEPARTMENT,
	ROW_NUMBER() OVER(PARTITION BY department ORDER BY salary DESC) as Rank_employees_by_salary_departmentwise
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	DENSE_RANK() OVER(ORDER BY salary desc) 
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	salary,
	NTILE(4) OVER(ORDER BY salary DESC)
FROM practice_schema.employee_data;

SELECT 
	emp_id,
	first_name,
	last_name,
	joining_date,
	ROW_NUMBER() OVER(ORDER BY joining_date ASC)
FROM practice_schema.employee_data

WITH CTE AS (
	SELECT 
		emp_id,
		first_name,
		last_name,
		department,
		salary,
		ROW_NUMBER() OVER(PARTITION BY department ORDER BY salary DESC) AS deptwise_salary
	FROM practice_schema.employee_data
) 
SELECT * 
FROM CTE
WHERE deptwise_salary <= 3;


WITH CTE AS
	(SELECT 
		emp_id,
		first_name,
		last_name,
		salary,
		DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rnk
	FROM practice_schema.employee_data)
SELECT * FROM CTE
WHERE salary_rnK = 5;

WITH CTE1 AS
	(SELECT 
		emp_id,
		first_name,
		last_name,
		department,
		salary,
		AVG(salary) OVER(PARTITION BY department) AS AVG_dept_salary
	FROM practice_schema.employee_data)
SELECT * FROM CTE1
WHERE salary > AVG_dept_salary;

WITH CTE AS(SELECT 
		emp_id,
		first_name,
		last_name,
		department,
		salary,
		DENSE_RANK() OVER(PARTITION BY department ORDER BY salary) AS deptwise_salary
FROM practice_schema.employee_data)
SELECT * FROM CTE
WHERE deptwise_salary=1

WITH CTE2 AS (SELECT 
	emp_id,
	first_name,
	last_name,
	department,
	age,
	ROW_NUMBER() OVER(PARTITION BY city ORDER BY AGE) AS t
FROM practice_schema.employee_data)
SELECT *FROM CTE2
WHERE t<=1

WITH CTE AS(SELECT 
	emp_id,
	first_name,
	last_name,
	is_active,
	CASE is_active
		WHEN 1 THEN 'Active'
		ELSE 'Resigned'
	END AS Status
FROM practice_schema.employee_data)
SELECT Count(Status) As Active_Employyes_Count
FROM CTE
WHERE Status='Active'

SELECT 
	COUNT(emp_id) No_of_employees_resigned,
	department
FROM practice_schema.employee_data
WHERE resignation_date IS NOT NULL
GROUP BY department
ORDER BY COUNT(emp_id);

SELECT 
	COUNT(emp_id),
	YEAR(joining_date)
FROM practice_schema.employee_data
GROUP BY YEAR(joining_date);

SELECT
	first_name,
	LEFT(first_name,3),
	last_name,
	RIGHT(last_name,2)
FROM practice_schema.employee_data

SELECT 'report.txt' AS Old_file_name,
REPLACE('report.txt','.text','.csv') as new_filename

select first_name,len(first_name) from practice_schema.employee_data;

select last_name,DATALENGTH(first_name),len(last_name) from practice_schema.employee_data;

SELECT first_name,CHARINDEX('a',first_name) from practice_schema.employee_data;

SELECT email, SUBSTRING(email, CHARINDEX('@',EMAIL), LEN(email) - CHARINDEX('@',EMAIL) + 1) from practice_schema.employee_data

SELECT email,REPLACE(email,'example','company') FROM practice_schema.employee_data

SELECT first_name FROM practice_schema.employee_data
where len(first_name)>6;

SELECT last_name from practice_schema.employee_data
where UPPER(LEFT(last_name,1)) IN ('a','e','i','o','u');

SELECT
	emp_id,
	YEAR(joining_date)
FROM practice_schema.employee_data
WHERE YEAR(JOINING_DATE)=YEAR(GETDATE()) - 5;

SELECT
	emp_id,
	DATENAME(Month,joining_date)
FROM practice_schema.employee_data
WHERE DATEPART(Month,joining_date)=1;

SELECT
	emp_id,
	DATENAME(WEEKDAY,joining_date)
FROM practice_schema.employee_data
WHERE DATENAME(WEEKDAY,joining_date) LIKE 'SUN%';

SELECT
	emp_id,
	YEAR(joining_date) AS joined_year,
	YEAR(resignation_date) AS resigned_year,
	DATEDIFF(YEAR,joining_date,COALESCE(resignation_date,GETDATE())) AS Years_Of_experience
FROM practice_schema.employee_data;

SELECT
	emp_id,
	DATENAME(MONTH,joining_date) AS joined_MONTH,
	DATENAME(MONTH,resignation_date) AS resigned_MONTH
FROM practice_schema.employee_data
WHERE DATENAME(MONTH,joining_date) = DATENAME(MONTH,resignation_date) and YEAR(joining_date)<>YEAR(resignation_date);


SELECT
	emp_id,
	YEAR(joining_date) AS joined_year,
	YEAR(resignation_date) AS resigned_year,
	DATEDIFF(DAY,joining_date,COALESCE(resignation_date,GETDATE())) AS Years_Of_experience
FROM practice_schema.employee_data;

SELECT emp_id,Salary FROM practice_schema.employee_data WHERE SALARY > (SELECT AVG(SALARY) FROM practice_schema.employee_data);


