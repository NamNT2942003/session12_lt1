

DROP SCHEMA IF EXISTS lt1 CASCADE;
CREATE SCHEMA lt1;
SET search_path TO lt1;

CREATE TABLE customers(
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);
CREATE TABLE customer_log(
    log_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    action_time TIMESTAMP
);
CREATE FUNCTION after_insert_log()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
    begin
        INSERT INTO customer_log(customer_name, action_time) values
        (new.name,now());
        RETURN NEW;
    end;
    $$;
CREATE TRIGGER trg_after_insert_log after insert on customers
    for each row
    execute function after_insert_log();

INSERT INTO customers(name, email) VALUES ('Nguyen Van A', 'a@gmail.com');
INSERT INTO customers(name, email) VALUES ('Tran Thi B', 'b@gmail.com');

SELECT * FROM customer_log;

