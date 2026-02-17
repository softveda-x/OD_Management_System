<%@ page import="java.sql.*, java.util.*, com.od.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Session check - only teacher
    if (session == null || session.getAttribute("userId") == null 
        || !"TEACHER".equalsIgnoreCase((String)session.getAttribute("userRole"))) {
        response.sendRedirect("home.html");
        return;
    }

    // Get ID parameter
    String idParam = request.getParameter("id");
    if (idParam == null || idParam.trim().isEmpty()) {
        response.sendRedirect("teacher_view.jsp");
        return;
    }

    int id = 0;
    try {
        id = Integer.parseInt(idParam);
    } catch (NumberFormatException nfe) {
        response.sendRedirect("teacher_view.jsp");
        return;
    }

    // Fetch entry from DB
    String name="", roll="", reg="", od_date="", od_time="", reason="", permitted="";
    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement("SELECT * FROM od_entries WHERE id=?")) {
        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                name = rs.getString("name");
                roll = rs.getString("roll_no");
                reg = rs.getString("reg_no");
                od_date = rs.getString("od_date");
                od_time = rs.getString("od_time");
                reason = rs.getString("reason");
                permitted = rs.getString("permitted");
            } else {
                response.sendRedirect("teacher_view.jsp");
                return;
            }
        }
    } catch (Exception e) {
        // ignore errors silently
        response.sendRedirect("teacher_view.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit OD Entry</title>
<style type="text/css">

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
  input[type="date"],
  input[type="time"],
  textarea,
  select {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 4px;
    box-sizing: border-box;
    font-size: 14px;
  }

  textarea {
    resize: vertical;
    min-height: 60px;
  }

  input[type="submit"] {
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

  input[type="submit"]:hover {
    background-color: #005a9e;
    transform: scale(1.02);
  }



</style>
</head>
<body>
<h2>Edit Entry ID: <%= id %></h2>
<form action="UpdateEntryServlet" method="post">
<input type="hidden" name="id" value="<%= id %>" />
<label>Name:</label><input type="text" name="name" value="<%= name %>" /><br/>
<label>Roll No:</label><input type="text" name="roll_no" value="<%= roll %>" /><br/>
<label>Reg No:</label><input type="text" name="reg_no" value="<%= reg %>" /><br/>
<label>Date:</label><input type="date" name="od_date" value="<%= od_date %>" /><br/>
<label>Time:</label><input type="time" name="od_time" value="<%= od_time %>" /><br/>
<label>Reason:</label><textarea name="reason"><%= reason %></textarea><br/>
<label>Status:</label>
<select name="permitted">
<option value="">--Select--</option>
<option value="Permitted" <%= "Permitted".equalsIgnoreCase(permitted)?"selected":"" %>>Permitted</option>
<option value="Not Permitted" <%= "Not Permitted".equalsIgnoreCase(permitted)?"selected":"" %>>Not Permitted</option>
</select><br/><br/>
<input type="submit" value="Save Changes" />
 <%--button type="submit" value="submit-btn">Save Changes</button--%>

</form>
</body>
</html>
