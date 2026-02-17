<%@ page import="java.sql.*, com.od.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Auth check
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    String roleSession = (String) session.getAttribute("userRole");
    if (roleSession == null || !(roleSession.equalsIgnoreCase("TEACHER") || roleSession.equalsIgnoreCase("STUDENT"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("manage_users.jsp?error=missing_id");
        return;
    }
    int userId = 0;
    try { userId = Integer.parseInt(idParam); } catch (Exception ex) { response.sendRedirect("manage_users.jsp?error=bad_id"); return; }

    String username="", name="", email="", role="";
    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement("SELECT username,name,email,role FROM users WHERE id=?")) {
        ps.setInt(1, userId);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                username = rs.getString("username");
                name = rs.getString("name");
                email = rs.getString("email");
                role = rs.getString("role");
            } else {
                response.sendRedirect("manage_users.jsp?error=notfound");
                return;
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("manage_users.jsp?error=db");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit User</title>
    
 <style>
    
    body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #F8F8F8,#FFFFF0,#FFFAF0);
    padding: 30px;
  }

  h2 {
    text-align: center;
    color: #333;
    margin-bottom: 20px;
  }

  form {
    max-width: 500px;
    margin: auto;
    background-color: #fff;
    padding: 25px;
    border-radius: 8px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
  }

  label {
    display: block;
    margin-top: 15px;
    font-weight: bold;
    color: #555;
  }

  input[type="text"],
  input[type="email"],
  select {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 4px;
    box-sizing: border-box;
    font-size: 14px;
  }

  .btn {
    margin-top: 25px;
    width: 100%;
    padding: 12px;
    background-color: #0078D4;
    color: white;
    border: none;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.2s ease;
  }

  .btn:hover {
    background-color: #005a9e;
    transform: scale(1.02);
  }

  a {
    display: block;
    text-align: center;
    margin-top: 20px;
    color: #0078D4;
    text-decoration: none;
    font-weight: bold;
  }

  a:hover {
   text-decoration: underline;
  }
   </style>
</head>
<body>
    <h2>Edit User - <%= username %></h2>
    <form action="UpdateUserServlet" method="post">
        <input type="hidden" name="id" value="<%= userId %>"/>
        <label>Username (cannot change)</label>
        <input type="text" name="username" value="<%= username %>" readonly />

        <label>Name</label>
        <input type="text" name="name" value="<%= name != null ? name : "" %>" required />

        <label>Email</label>
        <input type="email" name="email" value="<%= email != null ? email : "" %>" />

        <label>Role</label>
        <select name="role" required>
            <option value="STUDENT" <%= "STUDENT".equalsIgnoreCase(role) ? "selected" : "" %>>Student</option>
            <option value="TEACHER" <%= "TEACHER".equalsIgnoreCase(role) ? "selected" : "" %>>Teacher</option>
            
        </select>

        <br/>
        <button type="submit" class="btn">Update</button>
    </form>
    <p><a href="manage_users.jsp">Back</a></p>
</body>
</html>
