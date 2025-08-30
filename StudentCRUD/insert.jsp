<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Add Student</title>
</head>
<body>
<h2>Add Student</h2>

<form method="post">
    Roll No: <input type="text" name="roll_no" required><br>
    Name: <input type="text" name="name" required><br>
    Email: <input type="text" name="email" required><br>
    Program: <input type="text" name="program" required><br>
    <input type="submit" value="Add Student">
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
            "INSERT INTO students (roll_no, name, email, program) VALUES (?, ?, ?, ?)"
        );
        ps.setString(1, roll_no);
        ps.setString(2, name);
        ps.setString(3, email);
        ps.setString(4, program);

        int inserted = ps.executeUpdate();
        if(inserted > 0) {
            out.println("<p style='color:green;'>Student added successfully!</p>");
        } else {
            out.println("<p style='color:red;'>Failed to add student.</p>");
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
