CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    base_salary NUMERIC,
    document varchar(30) NOT NULL,
    CONSTRAINT customers_document_unique UNIQUE (document),
    CONSTRAINT customers_email_unique UNIQUE (email)
);