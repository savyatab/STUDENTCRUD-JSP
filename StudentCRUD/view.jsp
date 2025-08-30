<%@ page import="java.sql.*" %>
<html>
<head>
    <title>View Students</title>
</head>
<body>
<h2>Student List</h2>

<%
Connection conn = null;
Statement stmt = null;
ResultSet rs = null;

try {
    // Load PostgreSQL driver
    Class.forName("org.postgresql.Driver");

    // Connect to PostgreSQL
    conn = DriverManager.getConnection(
        "jdbc:postgresql://localhost:5433/studentdb", "postgres", "12345"
    );

    // Query students table
    stmt = conn.createStatement();
    rs = stmt.executeQuery("SELECT * FROM students");

    out.println("<table border='1' cellpadding='5'>");
    out.println("<tr><th>ID</th><th>Roll No</th><th>Name</th><th>Email</th><th>Program</th></tr>");

    while(rs.next()) {
        out.println("<tr>");
        out.println("<td>" + rs.getInt("id") + "</td>");
        out.println("<td>" + rs.getString("roll_no") + "</td>");
        out.println("<td>" + rs.getString("name") + "</td>");
        out.println("<td>" + rs.getString("email") + "</td>");
        out.println("<td>" + rs.getString("program") + "</td>");
        out.println("</tr>");
    }
    out.println("</table>");

} catch(Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
} finally {
    try { if(rs != null) rs.close(); } catch(Exception e2) {}
    try { if(stmt != null) stmt.close(); } catch(Exception e2) {}
    try { if(conn != null) conn.close(); } catch(Exception e2) {}
}
%>

</body>
</html>
