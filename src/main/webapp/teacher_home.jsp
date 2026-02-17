<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
  if (session == null || session.getAttribute("userId") == null || !"TEACHER".equals(session.getAttribute("userRole"))) {
    response.sendRedirect("index.jsp");
    return;
  }
%>
<html><head><title>Teacher Home</title>
<style type="text/css">

body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background: linear-gradient(to right, #F8F8F8,#FFFFF0,#FFFAF0);
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100vh;
  margin: 0;
}

h2 {
  color: #333;
  margin-bottom: 20px;
}


form {
  background-color: #fff;
  padding: 25px 50px;
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  width: 300px;
}

form input[type="text"],
form select {
  width: 100%;
  padding: 10px;
  margin-top: 6px;
  margin-bottom: 16px;
  border: 1px solid #ccc;
  border-radius: 5px;
  box-sizing: border-box;
  
}

form button {
  width: 100%;
  padding: 10px;
  background-color: #0078d4;
  color: white;
  border: none;
  border-radius: 5px;
  font-weight: bold;
  cursor: pointer;
  transition: background-color 0.3s ease;
}
form button:hover {
  background-color: #005fa3;
}
p {
  margin-top: 20px;
  font-size: 14px;
}

p a {
  color: #0078d4;
  text-decoration: none;
  margin: 0 5px;
}

p a:hover {
  text-decoration: underline;
  display: inline-block;
  transition: transform 0.3s ease, color 0.3s ease;
  color: black; 
}

.hover-effect:hover {
  transform: scale(1.5); 
  color: red;            
}

</style>
</head><body>
<h2>Welcome, <%= session.getAttribute("userName") %> (Teacher)</h2>

<form action="TeacherSearchServlet" method="get">
  Search (Name or Roll): <input type="text" name="q" required>
  <button type="submit">Search</button>
</form>
<p><a href="LogoutServlet">Logout</a></p>

<% if ("1".equals(request.getParameter("updated"))) { %>
  <p style="color:green">Updated successfully.</p>
<% } %>
<%-- place this where menu/navbar/dashboard is rendered --%>
<%
    String role = (String) session.getAttribute("userRole");
    if (role != null && (role.equalsIgnoreCase("TEACHER") || role.equalsIgnoreCase("STUDENT"))) {
%>
    <p><a href="manage_users.jsp">Manage Users</a></p>
<%
    } else {
%>
    <p>Welcome student. <a href="student_entries.jsp">My Entries</a></p>
<%
    }
%>

</body></html>
