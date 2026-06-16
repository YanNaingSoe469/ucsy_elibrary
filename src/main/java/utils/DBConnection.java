package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	
	private static Connection connection;
	
	public static Connection openConnection() {
		
		try {
			
			// load Driver
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			// Create connection to database
			connection = DriverManager.getConnection("jdbc:mysql://localhost/ucsylibrary", "root", "Ucsy2022!");
			
		}catch(ClassNotFoundException | SQLException exception) {
			
			exception.printStackTrace();
		}
		
		return connection;
	}

}