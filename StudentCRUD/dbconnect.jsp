<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:postgresql://localhost:5433/studentdb";
    String user = "postgres"; // your PostgreSQL username
    String pass = "12345"; // your PostgreSQL password

    Connection conn = null;
    try {
        Class.forName("org.postgresql.Driver"); // PostgreSQL driver
        conn = DriverManager.getConnection(url, user, pass);
    } catch(Exception e) {
        out.println("DB Connection Error: " + e.getMessage());
    }
%>  