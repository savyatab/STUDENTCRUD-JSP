<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:postgresql://localhost:5433/studentdb";
    String user = "postgres";
    String pass = "12345";

    Connection conn = null;

    try {
        // Load PostgreSQL driver
        Class.forName("org.postgresql.Driver");

        // Connect to the database
        conn = DriverManager.getConnection(url, user, pass);
        out.println("<p style='color:green;'>Database connected successfully!</p>");
    } catch (ClassNotFoundException e) {
        out.println("<p style='color:red;'>PostgreSQL Driver not found: " + e.getMessage() + "</p>");
    } catch (SQLException e) {
        out.println("<p style='color:red;'>Database connection error: " + e.getMessage() + "</p>");
    } finally {
        // Close the connection
        if (conn != null) {
            try {
                conn.close();
                out.println("<p>Connection closed.</p>");
            } catch (SQLException e) {
                out.println("<p>Error closing connection: " + e.getMessage() + "</p>");
            }
        }
    }
%>

<html>
<head>
    <title>Student CRUD</title>
</head>
<body>
    <h2>Welcome to Student CRUD Application</h2>

    <ul>
        <li><a href="insert.jsp">Add Student</a></li>
        <li><a href="view.jsp">View Students</a></li>
        <li><a href="update.jsp">Update Student</a></li>
        <li><a href="delete.jsp">Delete Student</a></li>
    </ul>
</body>
</html>
