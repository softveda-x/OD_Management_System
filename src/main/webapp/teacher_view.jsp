<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map, java.util.Collections" %>
<%
    // Authorization: only teacher
    if (session == null || session.getAttribute("userId") == null || !"TEACHER".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    // Safely get 'entries' from servlet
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
<title>View Student Entries</title>
<style>

 table { 
    border-collapse: collapse; 
    width: 99%; 
}
th, td { 
    border: 1.5px solid #999; 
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
  margin-bottom: 30px;
  color: #2c3e50;
}

/* === SEARCH FORM CENTERED === */
form[action="TeacherSearchServlet"] {
  max-width: 350px;
  margin: 0 auto 30px auto;
  background-color: #fff;
  padding: 20px 30px;
  border-radius: 10px;
  border: 1px solid #999; 
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

form[action="TeacherSearchServlet"] label {
  font-weight: 600;
  color: #444;
  margin-bottom: 10px;
}

form[action="TeacherSearchServlet"] input[type="text"] {
  width: 80%;
  padding: 10px 14px;
  margin-bottom: 15px;
  border: 1px solid #ccc;
  border-radius: 6px;
  box-sizing: border-box;
  font-size: 15px;
  transition: all 0.3s ease;
}

form[action="TeacherSearchServlet"] input[type="text"]:focus {
  border-color: #0078D4;
  box-shadow: 0 0 6px rgba(0,120,212,0.3);
}

form[action="TeacherSearchServlet"] button[type="submit"] {
  background-color: #0078D4;
  color: white;
  padding: 10px 24px;
  border: none;
  border-radius: 6px;
  font-size: 15px;
  cursor: pointer;
  transition: background-color 0.3s ease, transform 0.2s ease;
}

form[action="TeacherSearchServlet"] button[type="submit"]:hover {
  background-color: #005a9e;
  transform: scale(1.05);
}

/* === TABLE === */
table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 20px;
  background-color: #fff;
  box-shadow: 0 2px 10px rgba(0,0,0,0.05);
  border-radius: 8px;
  overflow: hidden;
}

th, td {
  padding: 12px 15px;
  border-bottom: 1px solid #ddd;
  text-align: center;
}

th {
  background-color: #0078D4;
  color: white;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

tr:hover {
  background-color: #f9f9f9;
}

/* === BUTTONS === */
.btn-edit,
.btn-delete,
form button {
  display: inline-block;
  margin-right: 6px;
  padding: 7px 14px;
  font-size: 14px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  text-decoration: none;
  transition: background-color 0.3s ease, transform 0.2s ease;
}

/* Edit Button */
.btn-edit {
  background-color: #28a745;
  color: white;
}
.btn-edit:hover {
  background-color: #218838;
  transform: scale(1.05);
  color: black;
}

/* Delete Button */
.btn-delete {
  background-color: #dc3545;
  color: #fff;
}
.btn-delete:hover {
  background-color: #c82333;
  transform: scale(1.05);
}

/* Update Button */
form button {
  background-color: #0078D4;
  color: #fff;
}
form button:hover {
  background-color: #005a9e;
  transform: scale(1.05);
}

/* Status dropdown */
select {
  padding: 6px 10px;
  border-radius: 5px;
  border: 1px solid #ccc;
  margin-right: 6px;
  font-size: 14px;
}

/* Align buttons & dropdown nicely */
td form {
  display: inline-flex;
  align-items: center;
  gap: auto;
  margin: auto;
}

/* Center footer links */
p {
  text-align: center;
  margin-top: 30px;
  color: green;
}

a {
  color: #0078D4;
  text-decoration: none;
  font-weight: bold;
  margin: auto;
}

a:hover {
  text-decoration: underline;
  color:red;
}
py-1
{
margin-top: 20px; 
}

          
</style>
</head>
<body>
<h1>View Student Entries - <%= session.getAttribute("userName") %></h1>

<form action="TeacherSearchServlet" method="get" style="margin-bottom:15px;">
    <label>Search by Roll No or Name:</label>
    <input type="text" name="q" placeholder="Enter roll or name">
    <button type="submit" value="Search">Search</button>	
</form>


<% if (entries.isEmpty()) { %>
    <p>No entries found</p>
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
            <th>Action</th>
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
            
          
			<td>
			  <!-- Edit opens an edit page (or modal) -->
			  <a href="edit_entry.jsp?id=<%= row.get("id") %>" class="btn-edit py-1">Edit</a>
			  
			
			  <!-- Delete form with confirmation -->
			  <form action="DeleteEntryServlet" method="post" style="display:inline" onsubmit="return confirm('Are you sure you want to delete this entry?');">
			    <input type="hidden" name="id" value="<%= row.get("id") %>" />
			    <button type="submit" class="btn-delete py-1">Delete</button>
			  </form>
				  <form action="UpdateEntryServlet" method="post" class="inline-form">
			      <input type="hidden" name="id" value="<%= row.get("id") %>" />
			      <input type="hidden" name="name" value="<%= row.get("name") %>" />
			      <input type="hidden" name="roll_no" value="<%= row.get("roll_no") %>" />
			      <input type="hidden" name="reg_no" value="<%= row.get("reg_no") %>" />
			      <input type="hidden" name="od_date" value="<%= row.get("od_date") %>" />
			      <input type="hidden" name="od_time" value="<%= row.get("od_time") %>" />
			      <input type="hidden" name="reason" value="<%= row.get("reason") %>" />
			
			      <select name="permitted" required>
			          <option value="Permitted" 
			              <%= "Permitted".equals(row.get("permitted")) ? "selected" : "" %>>
			              Permitted
			          </option>
			          <option value="Not Permitted" 
			              <%= "Not Permitted".equals(row.get("permitted")) ? "selected" : "" %>>
			              Not Permitted
			          </option>
			      </select>
			
			      <button type="submit" class="py-1">Update</button>
			  </form>
			</td>

        </tr>
        <% } %>
    </table>
<% } %>



<p><a href="teacher_home.html">Back</a> | <a href="LogoutServlet">Logout</a></p>
</body>
</html>
