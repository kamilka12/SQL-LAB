DROP DATABASE IF EXISTS company;
CREATE DATABASE company;
USE company;

CREATE DATABASE IF NOT EXISTS company;
USE company;

CREATE TABLE department (
  department_id   INT PRIMARY KEY,
  department_name VARCHAR(50),
  city            VARCHAR(50),
  street          VARCHAR(50),
  building_no     INT
);

CREATE TABLE employee (
  employee_id     INT PRIMARY KEY,
  user_name       VARCHAR(60),
  first_name      VARCHAR(50),
  last_name       VARCHAR(50),
  position        VARCHAR(50),
  employment_date DATE,
  department_id   INT NULL,
  manager_id      INT NULL,
  rate            DECIMAL(10,2),
  bonus           DECIMAL(10,2) NULL
);

CREATE TABLE customer (
  customer_id  INT PRIMARY KEY,
  first_name   VARCHAR(50),
  last_name    VARCHAR(50),
  gender       CHAR(1),
  birth_date   DATE,
  phone_number VARCHAR(20),
  email        VARCHAR(80),
  discount     INT
);

CREATE TABLE product (
  product_id          INT PRIMARY KEY,
  product_name        VARCHAR(100),
  product_description VARCHAR(300),
  category            VARCHAR(50),
  manufacture         VARCHAR(50),
  product_type        VARCHAR(50),
  amount              INT,
  price               DECIMAL(10,2)
);

CREATE TABLE invoice (
  invoice_id         BIGINT PRIMARY KEY,
  employee_id        INT NULL,
  customer_id        INT NULL,
  payment_method     INT,
  transaction_moment DATETIME,
  status             INT
);

CREATE TABLE orders (
  orders_id      INT PRIMARY KEY,
  invoice_id     BIGINT NOT NULL,
  product_id     INT NOT NULL,
  order_datetime DATETIME NOT NULL,
  quantity       INT NOT NULL
);
