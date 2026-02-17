<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.od.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Only allow logged-in teacher/admin
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    String role = (String) session.getAttribute("userRole");
    if (role == null || !(role.equalsIgnoreCase("TEACHER") || role.equalsIgnoreCase("ADMIN"))) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<html>
<head>
    <title>Manage Users</title>
    <style>
     /* Reset some defaults */
body, h1, table {
    margin: 0;
    padding: 20px 15px;
    box-sizing: border-box;
    font-family: "Inter", "Segoe UI", Roboto, sans-serif;
}

/* Page layout */
body {
    background-color: #f5f7fa;
    color: #333;
    padding: 0px;
}

/* Title */
h1 {
    text-align: center;
    color: #2b2d42;
    font-size: 2rem;
    margin-bottom: 30px;
    letter-spacing: 0.5px;
}



/* Table styles */
table {
    width: 90%;
    margin: 0 auto;
    border-collapse: collapse;
    background-color: #fff;
    border-radius: 10px;
    
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0,0,0,0.05);
}

th, td {
    padding: 10px 18px;
    text-align: left;
    border: 1px solid #999; 
}

th {
    background-color: #374151;
    color: #fff;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    font-size: 0.9rem;
}

tr:nth-child(even) {
    background-color: #f9fafb;
}

tr:hover {
    background-color: #eef2ff;
    transition: background-color 0.3s ease;
}

/* Action buttons */
.btn-edit, .btn-delete {
    padding: 8px 14px;
    border-radius: 6px;
    text-decoration: none;
    font-size: 0.9rem;
    font-weight: 500;
    border: none;
    cursor: pointer;
    transition: all 0.3s ease;
}

/* Edit button */
.btn-edit {
    background-color: #3b82f6;
    color: white;
    margin-right: 6px;
}

.btn-edit:hover {
    background-color: #2563eb;
    box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3);
}

/* Delete button */
.btn-delete {
    background-color: #ef4444;
    color: white;
}

.btn-delete:hover {
    background-color: #dc2626;
    box-shadow: 0 2px 8px rgba(220, 38, 38, 0.3);
}

/* Form inside table cell */
form {
    display: inline;
}

/* Footer links */
p  {
    text-decoration: none;
    color: green;
    margin: 30px 8px;
    text-align: center;
}

p :hover {
    text-decoration: underline;
   
}

/* Responsive table */
@media (max-width: 768px) {
    table {
        width: 100%;
        font-size: 0.9rem;
    }

    th, td {
        padding: 10px;
    }

    p.success, p.error {
        width: 90%;
    }
}

    </style>
</head>
<body>
    <h1>Manage Users</h1>

    <% if (request.getParameter("deleted") != null) { %>
        <p class="success">User deleted successfully!</p>
    <% } else if (request.getParameter("updated") != null) { %>
        <p class="success">User updated successfully!</p>
    <% } else if (request.getParameter("error") != null) { %>
        <p class="error">Error: <%= request.getParameter("error") %></p>
    <% } %>

    <table>
        <tr>
            <th>ID</th>
            <th>Username</th>
            <th>Role</th>
            <th>Name</th>
            <th>Email</th>
            <th>Action</th>
        </tr>
        <%
            try (Connection con = DBConnection.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT id, username, role, name, email FROM users")) {
                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getString("role") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("email") %></td>
            <td>
                <a class="btn-edit" href="edit_user.jsp?id=<%= rs.getInt("id") %>">Edit</a>
                <form action="DeleteUserServlet" method="post" style="display:inline;" onsubmit="return confirm('Delete this user?');">
                    <input type="hidden" name="id" value="<%= rs.getInt("id") %>" />
                    <button type="submit" class="btn-delete">Delete</button>
                </form>
            </td>
        </tr>
        <% 
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='6' class='error'>Error loading users</td></tr>");
                e.printStackTrace();
            }
        %>
    </table>
    <p><a href="teacher_home.html">Back</a> | <a href="LogoutServlet">Logout</a></p>
</body>
</html>
