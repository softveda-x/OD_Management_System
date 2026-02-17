<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map, java.util.Collections" %>
<%
    // Authorization: ensure logged-in student
    if (session == null || session.getAttribute("userId") == null || !"STUDENT".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    // Safely get 'entries' from servlet. Suppress the unchecked cast warning because servlet sets List<Map<String,Object>>
    @SuppressWarnings("unchecked")
    List<Map<String,Object>> entries = (List<Map<String,Object>>) request.getAttribute("entries");
    if (entries == null) {
        entries = Collections.emptyList();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Entries</title>
<style>
    table { 
        border-collapse: collapse; 
        width: 98%; 
    }
    th, td { 
        border: 1px solid #999; 
        padding: 6px; 
        text-align: left; 
    }
    
 body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #F8F8F8,#FFFFF0,#FFFAF0);
    padding: 30px;
    color: #333;
  }

  h1 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 30px;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    background-color: #fff;
    box-shadow: 0 2px 8px rgba(0,0,0,0.05);
    margin-bottom: 30px;
  }

  th, td {
    padding: 12px 15px;
    border-bottom: 1px solid #ddd;
    text-align: left;
    font-size: 14px;
  }

  th {
    background-color: #0078D4;
    color: white;
    font-weight: 600;
  }

  tr:hover {
    background-color: #f1f1f1;
  }

  p {
    text-align: center;
    font-size: 20px;
    color: green;
  }

  a {
    color: #0078D4;
    text-decoration: none;
    font-weight: bold;
    margin: 0 10px;
  }

  a:hover {
    text-decoration: underline;
  }

  p a:first-child {
    margin-right: 20px;
  }

  
      
</style>
</head>
<body>
<h1>My Entries - <%= session.getAttribute("userName") %></h1>

<br>
<% if (entries.isEmpty()) { %>
    <p>Your Entries is Successfully Applied.</p>
<% } else { %>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Roll</th>
            <th>Reg No</th>
            <th>Date</th>
            <th>Time</th>
            <th>Reason</th>
            <th>Status</th>
        </tr>
        <% for (Map<String,Object> row : entries) { %>
        <tr>
            <td><%= row.get("id") %></td>
            <td><%= row.get("name") %></td>
            <td><%= row.get("roll_no") %></td>
            <td><%= row.get("reg_no") %></td>
            <td><%= row.get("od_date") %></td>
            <td><%= row.get("od_time") %></td>
            <td><%= row.get("reason") %></td>
            <td><%= row.get("permitted") %></td>
        </tr>
        <% } %>
    </table>
<% } %>
<p><a href="student_home.html">Back</a> | <a href="LogoutServlet">Logout</a></p>
</body>
</html>
