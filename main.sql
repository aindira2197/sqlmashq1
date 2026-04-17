CREATE DATABASE EnterpriseDB;
USE EnterpriseDB;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(255) DEFAULT 'Toshkent'
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) CHECK (salary > 0),
    hire_date DATE,
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Employees(emp_id)
);

CREATE TABLE Categories (
    cat_id INT PRIMARY KEY AUTO_INCREMENT,
    cat_name VARCHAR(100)
);

CREATE TABLE Products (
    prod_id INT PRIMARY KEY AUTO_INCREMENT,
    prod_name VARCHAR(255),
    price DECIMAL(10, 2),
    stock_quantity INT DEFAULT 0,
    cat_id INT,
    FOREIGN KEY (cat_id) REFERENCES Categories(cat_id)
);

CREATE TABLE Customers (
    cust_id INT PRIMARY KEY AUTO_INCREMENT,
    cust_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    region VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    cust_id INT,
    total_amount DECIMAL(15, 2),
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id)
);

CREATE TABLE OrderDetails (
    detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    prod_id INT,
    quantity INT,
    unit_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (prod_id) REFERENCES Products(prod_id)
);
