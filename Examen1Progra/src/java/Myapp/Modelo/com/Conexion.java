package Myapp.Modelo.com;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {
private static final String URL="jdbc:mysql://localhost:3306/videojuegos";
private static final String USER="root";
private static final String PASSWORD= "Admin$1234"; 

public static Connection getConnection() {
Connection c = null;
try {
Class.forName("com.mysql.cj.jdbc.Driver");
c = DriverManager.getConnection(URL, USER, PASSWORD);
} catch (Exception e) {
e.printStackTrace();
}
return c;
}
}