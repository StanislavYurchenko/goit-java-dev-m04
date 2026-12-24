import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.*;
import java.util.List;

public class Main {
    // In-memory H2 database (cleared after the program finishes)
    private static final String DB_URL = "jdbc:h2:mem:testdb";
    private static final String DB_USER = "sa";
    private static final String DB_PASSWORD = "";

    public static void main(String[] args) {
        List<String> initScripts = List.of(
                "src/main/resources/init_db.sql",
                "src/main/resources/populate_db.sql"
        );

        List<String> queryScripts = List.of(
                "src/main/resources/find_max_salary_worker.sql",
                "src/main/resources/find_max_projects_client.sql",
                "src/main/resources/find_longest_project.sql",
                "src/main/resources/find_youngest_eldest_workers.sql",
                "src/main/resources/print_project_prices.sql"
        );

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
             Statement stmt = conn.createStatement()) {

            // 1. Create tables and populate them with data
            for (String path : initScripts) {
                String sql = Files.readString(Path.of(path));
                stmt.execute(sql);
                System.out.println("Executed: " + path);
            }

            System.out.println("\n=== QUERY RESULTS ===");

            // 2. Execute analytical queries and print the results
            for (String path : queryScripts) {
                System.out.println("\n--- " + path + " ---");
                String sql = Files.readString(Path.of(path));

                try (ResultSet rs = stmt.executeQuery(sql)) {
                    printResultSet(rs);
                }
            }

        } catch (SQLException | IOException e) {
            e.printStackTrace();
        }
    }

    private static void printResultSet(ResultSet rs) throws SQLException {
        ResultSetMetaData metaData = rs.getMetaData();
        int columnCount = metaData.getColumnCount();

        // Print column headers
        for (int i = 1; i <= columnCount; i++) {
            System.out.printf("%-20s", metaData.getColumnLabel(i));
        }
        System.out.println();
        System.out.println("-".repeat(columnCount * 20));

        // Print rows
        while (rs.next()) {
            for (int i = 1; i <= columnCount; i++) {
                System.out.printf("%-20s", rs.getString(i));
            }
            System.out.println();
        }
    }
}