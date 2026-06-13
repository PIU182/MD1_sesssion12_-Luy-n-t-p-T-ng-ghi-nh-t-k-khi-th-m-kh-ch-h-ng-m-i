CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY ,
    name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE customers_log (
    log_id SERIAL PRIMARY KEY ,
    customer_name VARCHAR(50),
    action_time TIMESTAMP
);

CREATE OR REPLACE FUNCTION insert_customer_log()
RETURNS TRIGGER
AS $$
BEGIN
    INSERT INTO customers_log (customer_name, action_time)
    VALUES (NEW.name, CURRENT_TIMESTAMP);

    RETURN NEW;
end;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_customer_insert_log
AFTER INSERT ON customers
FOR EACH ROW
EXECUTE FUNCTION insert_customer_log();


INSERT INTO customers (name, email) VALUES
    ('Nguyen Van A', 'a@gmail.com'),
    ('Tran Thi B', 'b@gmail.com'),
    ('Le Van C', 'c@gmail.com');

SELECT * FROM customers;
SELECT * FROM customers_log;