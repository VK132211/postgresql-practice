DROP TABLE IF EXISTS basics.courses;

CREATE TABLE basics.courses(
    id SERIAL PRIMARY KEY,

    course_name TEXT NOT NULL,

    description TEXT,

    price NUMERIC(10,2) CHECK(price>=0) NOT NULL DEFAULT 0.00,

    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.courses (course_name, description, price) VALUES 
    ('Course 1', 'Description 1', 99.99),
    ('Course 2', 'Description 2', 149.99),
    ('Course 3', 'Description 3', 199.99);

    select * from basics.courses;