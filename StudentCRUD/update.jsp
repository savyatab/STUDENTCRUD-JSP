<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Update Student</title>
</head>
<body>
<h2>Update Student</h2>

<form method="post">
    Roll No (to update): <input type="text" name="roll_no" required><br>
    New Name: <input type="text" name="name" required><br>
    New Email: <input type="text" name="email" required><br>
    New Program: <input type="text" name="program" required><br>
    <input type="submit" value="Update Student">
</form>

<%
String roll_no = request.getParameter("roll_no");
String name = request.getParameter("name");
String email = request.getParameter("email");
String program = request.getParameter("program");

if(roll_no != null && !roll_no.trim().isEmpty()) {
    Connection conn = null;
    PreparedStatement ps = null;
    try {
        Class.forName("org.postgresql.Driver");
        conn = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5433/studentdb", "postgres", "12345"
        );

        ps = conn.prepareStatement(
            "UPDATE students SET name=?, email=?, program=? WHERE roll_no=?"
        );
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, program);
        ps.setString(4, roll_no);

        int updated = ps.executeUpdate();
        if(updated > 0) {
            out.println("<p style='color:green;'>Student updated successfully!</p>");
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
