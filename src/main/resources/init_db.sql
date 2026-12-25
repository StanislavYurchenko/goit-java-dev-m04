CREATE TABLE IF NOT EXISTS worker (
    id IDENTITY PRIMARY KEY,
    name VARCHAR(1000) NOT NULL CHECK (CHAR_LENGTH(name) >= 2),
    birthday DATE CHECK (YEAR(birthday) > 1900),
    level VARCHAR(10) NOT NULL CHECK (level IN ('Trainee', 'Junior', 'Middle', 'Senior')),
    salary INT CHECK (salary >= 100 AND salary <= 100000)
);

CREATE TABLE IF NOT EXISTS client (
    id IDENTITY PRIMARY KEY,
    name VARCHAR(1000) NOT NULL CHECK (CHAR_LENGTH(name) >= 2)
);

CREATE TABLE IF NOT EXISTS project (
    id IDENTITY PRIMARY KEY,
    client_id BIGINT NOT NULL REFERENCES client(id),
    start_date DATE NOT NULL,
    finish_date DATE NOT NULL,
    CHECK (finish_date > start_date)
);

CREATE TABLE IF NOT EXISTS project_worker (
                                              project_id BIGINT REFERENCES project(id),
    worker_id BIGINT REFERENCES worker(id),
    PRIMARY KEY (project_id, worker_id)
    );