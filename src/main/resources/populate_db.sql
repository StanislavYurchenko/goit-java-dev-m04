INSERT INTO worker (name, birthday, level, salary)
VALUES
    ('John Doe', '1995-05-15', 'Middle', 3500),
    ('Jane Smith', '1998-08-22', 'Junior', 900),
    ('Alex Brown', '1990-11-03', 'Senior', 7500),
    ('Maria Garcia', '2002-03-14', 'Trainee', 500),
    ('David Wilson', '1988-07-19', 'Senior', 7500),
    ('Olena Koval', '1996-12-01', 'Middle', 3200),
    ('Maksym Bondar', '1999-02-28', 'Junior', 1200),
    ('Anna Shevchenko', '2003-09-10', 'Trainee', 450),
    ('Oleh Tkachenko', '1992-04-25', 'Senior', 6000),
    ('Sofiia Melnyk', '1994-06-30', 'Middle', 2800),
    ('Ivan Kovalchuk', '1985-01-12', 'Senior', 5800),
    ('Kateryna Moroz', '2003-09-10', 'Junior', 1100);

INSERT INTO client (name)
VALUES
    ('Google'),
    ('Microsoft'),
    ('Amazon'),
    ('Meta'),
    ('Apple');

INSERT INTO project (client_id, start_date, finish_date)
VALUES
    (1, '2023-01-10', '2024-01-10'),
    (1, '2023-03-01', '2025-03-01'),
    (1, '2024-02-01', '2024-08-01'),
    (2, '2022-05-15', '2025-05-15'),
    (2, '2023-09-01', '2024-03-01'),
    (2, '2024-01-20', '2024-11-20'),
    (3, '2023-06-01', '2024-06-01'),
    (3, '2024-03-10', '2024-05-10'),
    (4, '2022-01-01', '2025-01-01'),
    (5, '2023-10-01', '2024-04-01');

INSERT INTO project_worker (project_id, worker_id)
VALUES
    (1, 1), (1, 2), (1, 3),
    (2, 3), (2, 4), (2, 5), (2, 6),
    (3, 1), (3, 7),
    (4, 5), (4, 9), (4, 11), (4, 12), (4, 8),
    (5, 6), (5, 10),
    (6, 2), (6, 7), (6, 9),
    (7, 1), (7, 4), (7, 10),
    (8, 8), (8, 12),
    (9, 3), (9, 5), (9, 11),
    (10, 6), (10, 7), (10, 9);