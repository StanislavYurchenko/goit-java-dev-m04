# Project Management Database (H2 & JDBC)

A Java/Gradle project that initializes, populates, and queries a relational project management database using **H2 Database** and **JDBC**.

## Tech Stack
* **Java** (Gradle with Kotlin DSL)
* **H2 Database** (`com.h2database:h2:2.2.224`)
* **JDBC**

## Project Structure
```text
├── build.gradle.kts
└── src
    └── main
        ├── java
        │   └── ua.goit
        │       └── Main.java
        └── resources
            ├── init_db.sql
            ├── populate_db.sql
            ├── find_max_salary_worker.sql
            ├── find_max_projects_client.sql
            ├── find_longest_project.sql
            ├── find_youngest_eldest_workers.sql
            └── print_project_prices.sql
```

## Database Schema
The schema is defined in `init_db.sql` and includes four tables:
* **`worker`** — stores employee details (`id`, `name`, `birthday`, `level`, `salary`)
* **`client`** — stores client information (`id`, `name`)
* **`project`** — stores projects linked to clients (`id`, `client_id`, `start_date`, `finish_date`)
* **`project_worker`** — junction table mapping the many-to-many relationship between `project` and `worker`

## SQL Scripts
1. `init_db.sql` — Creates the database tables with primary keys, foreign keys, and constraints.
2. `populate_db.sql` — Inserts sample data for workers (all levels: `Trainee`, `Junior`, `Middle`, `Senior`), clients, projects, and worker assignments.
3. `find_max_salary_worker.sql` — Finds the worker(s) with the highest salary.
4. `find_max_projects_client.sql` — Finds the client(s) with the highest number of projects.
5. `find_longest_project.sql` — Finds the project(s) with the longest duration in months.
6. `find_youngest_eldest_workers.sql` — Finds the youngest and eldest worker(s) using `UNION`.
7. `print_project_prices.sql` — Calculates the total price of each project (`sum of worker salaries * duration in months`) sorted in descending order.

## How to Run
1. Clone the repository:
   ```bash
   git clone <your-repo-url>
   cd goit-java-dev-m04
   ```
2. Reload Gradle dependencies and run `Main.java` from IntelliJ IDEA, or execute via terminal:
   ```bash
   ./gradlew run
   ```
3. The application spins up an in-memory H2 database (`jdbc:h2:mem:testdb`), runs `init_db.sql` and `populate_db.sql`, executes all analytical queries, and prints the formatted results to the console.