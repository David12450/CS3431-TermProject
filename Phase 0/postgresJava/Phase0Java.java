import java.sql.*;

public class Phase0Java {

// Replace the "USERID" and "PASSWORD" with your PostgreSQL username and password (the postgreSQL user you created in Phase2).

	private static final String USERID = "davidz";
  	private static final String PASSWORD = "davidDATABASE";

	public static Connection connect2postgres () {
		Connection connection = null;
		try {
			// Register the PostgreSQL driver
			Class.forName("org.postgresql.Driver");

		} catch (ClassNotFoundException e){
			System.out.println("Where is your PostgreSQL JDBC Driver?");
			e.printStackTrace();
			return connection;
		}
		System.out.println("PostgreSQL JDBC Driver Registered!");
		try {
			// create the connection string
			// REPLACE THE DATABASE IN THE CONNECTION STRING (i.e., yelpdb) WITH YOUR OWN PROJECT DATABASE NAME 
			connection = DriverManager.getConnection(
					"jdbc:postgresql://localhost:5432/tempdb", USERID, PASSWORD);
		} catch (SQLException e) {
			System.out.println("Connection Failed! Check output console");
			e.printStackTrace();
			return connection;
		}
		System.out.println("PostgreSQL JDBC Driver Connected!");
		return connection;
	}

	public static void dropQuery (Connection conn) {
		// Try-with-resources to auto-close resources
		try {
			PreparedStatement stmt = conn.prepareStatement("""
                     	DROP TABLE Cat;""");
			int rowsInserted = stmt.executeUpdate();
			System.out.println(String.format("Dropped table: Cat"));
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	public static void createQuery (Connection conn) {
		// Try-with-resources to auto-close resources
		try {
			PreparedStatement stmt = conn.prepareStatement("""
                     	CREATE TABLE Cat (name VARCHAR PRIMARY KEY,  
                     	                breed VARCHAR);""");
			int rowsInserted = stmt.executeUpdate();
			System.out.println(String.format("Created table Cat!"));
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	public static void insertQuery (Connection conn) {
		// Try-with-resources to auto-close resources
		try {
			PreparedStatement stmt = conn.prepareStatement("""
                               INSERT INTO Cat(name, breed)
                                VALUES (?, ?)""");
			stmt.setString(1, "Snow");
			stmt.setString(2, "Turkish Angora");
			int rowsInserted = stmt.executeUpdate();
			System.out.println(String.format("Inserted tuple: (%s, %s) ", "Snow", "Turkish Angora"));
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	/*Execute a query to create a table*/
	public static void selectQuery (Connection conn) {
		// Try-with-resources to auto-close resources
		try {
			 PreparedStatement stmt = conn.prepareStatement("""
                               SELECT * FROM Cat 
                               WHERE breed = ?; """);
			 stmt.setString(1, "Turkish Angora");
			 ResultSet rs = stmt.executeQuery();

			// Process the result set
			while (rs.next()) {
				String name = rs.getString("name");
				String breed = rs.getString("breed");
				System.out.println("Name: " + name + ", Breed: " + breed);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}


	public static void main(String[] args) {
		// Create PostgreSQL connection
		Connection connection = connect2postgres();
		if (connection == null){
			System.out.println("Connection Failed! Check output console");
			return;
		}
        // Pass the "connection object"  to your functions as argument.


		dropQuery(connection);
		createQuery(connection);
		insertQuery(connection);
		selectQuery(connection);

		try {
			connection.close();
		} catch (SQLException e) {
			System.out.println("Get Data Failed! Check output console");
			e.printStackTrace();
			return;
		}
	}
	
}

