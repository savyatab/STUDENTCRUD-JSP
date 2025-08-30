<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Delete Student</title>
</head>
<body>
<h2>Delete Student</h2>

<form method="post">
    Roll No (to delete): <input type="text" name="roll_no" required>
    <input type="submit" value="Delete Student">
</form>

<%
String roll_no = request.getParameter("roll_no");

if(roll_no != null && !roll_no.trim().isEmpty()) {
    Connection conn = null;
    PreparedStatement ps = null;
    try {
        Class.forName("org.postgresql.Driver"); // PostgreSQL driver
        conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5433/studentdb", "postgres", "12345"
        );

        ps = conn.prepareStatement("DELETE FROM students WHERE roll_no = ?");
        ps.setString(1, roll_no);

        int deleted = ps.executeUpdate();
        if(deleted > 0) {
            out.println("<p style='color:green;'>Student deleted successfully!</p>");
        } else {
            out.println("<p style='color:red;'>No student found with Roll No: " + roll_no + "</p>");
        }

    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        try { if(ps != null) ps.close(); } catch(Exception e) {}
        try { if(conn != null) conn.close(); } catch(Exception e) {}
    }
}
%>

<hr>
<p>
    <a href="index.jsp">Home</a> |
    <a href="insert.jsp">Add Student</a> |
    <a href="view.jsp">View Students</a> |
    <a href="update.jsp">Update Student</a> |
    <a href="delete.jsp">Delete Student</a>
</p>
</body>
</html>
