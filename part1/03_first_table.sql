DROP TABLE IF EXISTS basics.students;

CREATE TABLE basics.students(
    id SERIAL PRIMARY KEY,

    name TEXT NOT NULL,

    email TEXT NOT NULL UNIQUE,

    age INTEGER CHECK(age>=18),

    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO basics.students (name, email, age) VALUES ('John Doe', 'john.doe@example.com', 25), ('Jane Smith', 'jane.smith@example.com', 30), ('Bob Johnson', 'bob.johnson@example.com', 35);

 SELECT * FROM basics.students;