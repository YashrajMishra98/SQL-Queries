-- 1. Implementing PRIMARY KEY, UNIQUE & NOT NULL Contraints
CREATE TABLE users(
    user_id INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,

    CONSTRAINT users_email_unique UNIQUE (name, email),
    CONSTRAINT users_pk PRIMARY KEY (user_id, name)
);

-- 2. Implementing AUTO_INCREMENT Constraint
CREATE TABLE users(
    user_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- 3. Implementing Check Contraint
CREATE TABLE students(
    student_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INTEGER,

    CONSTRAINT students_age_check CHECK (age > 6 AND age < 25)
);

-- 4. Implementing Default Constraint
CREATE TABLE ticket(
	  ticket_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    travel_date DATETIME DEFAULT CURRENT_TIMESTAMP
)

-- 5. Implementing FOREIGN KEY Constraint
CREATE TABLE customers(
    cid INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE
)

CREATE TABLE orders(
  	oid INTEGER PRIMARY KEY AUTO_INCREMENT,
  	cid INTEGER NOT NULL, 
    order_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT orders_fk FOREIGN KEY (cid) REFERENCES customers(cid)
)

--  Referential Actions - CASCADE, RESTRICT, SET NULL, SET DEFAULT
-- 1. CASCADE
CREATE TABLE orders(
	  order_id INtEGER PRIMARY KEY AUTO_INCREMENT,
    cid INTEGER NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT orders_fk FOREIGN KEY (cid) REFERENCES customers(cid)
    ON DELETE CASCADE
    ON UPDATE CASCADE
)

-- ALTER Tables in SQL
-- 1. ADD Columns
ALTER TABLE customers 
ADD COLUMN surname VARCHAR(255) NOT NULL AFTER name,
ADD COLUMN pan_number VARCHAR(255) AFTER surname,
ADD COLUMN joining_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP

-- 2. DROP Columns
ALTER TABLE customers
DROP COLUMN pan_number, 
DROP COLUMN surname

-- 3. MODIFY Column
ALTER TABLE orders
MODIFY COLUMN order_id VARCHAR(255)

--  All these ALTER Table Functions can be applied on COnstraints as well
--  You can't edit the Column for that you have to DROP that Column and then ADD it
