<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
  if (session == null || session.getAttribute("userId") == null || !"STUDENT".equals(session.getAttribute("userRole"))) {
    response.sendRedirect("index.jsp");
    return;
  }
%>
<html><head><title>Student Home</title>
<style type="text/css">
body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background: linear-gradient(to right, #F8F8F8,#FFFFF0,#FFFAF0);
  margin: 0;
  padding: 0;
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
}

.container {
  text-align: center;
  max-width: 600px;
  width: 100%;
}

h2, h3 {
  margin-bottom: 10px;
  color: #2c3e50;
}

form {
  background-color: #ffffff;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
  text-align: left;
}

input[type="text"],
input[type="date"],
input[type="time"],
textarea {
  width: 100%;
  padding: 10px 12px;
  margin: 10px 0 20px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 15px;
  box-sizing: border-box;
}

textarea {
  resize: vertical;
  min-height: 80px;
}

button[type="submit"] {
  background-color: #007bff;
  color: white;
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  font-size: 16px;
  cursor: pointer;
  display: block;
  margin: 0 auto;
  transition: background-color 0.3s ease;
}

button[type="submit"]:hover {
  background-color: #0056b3;
}




</style>
</head>
<body>
  <div class="container">
   <!--   <h2>Welcome, <%= session.getAttribute("userName") %> (Student)</h2> -->
    <h2>Apply OD / Participation</h2>

    <form action="AddEntryServlet" method="post">
      Name: <input type="text" name="name" required>
      <br>
      Roll No: <input type="text" name="roll_no" required>
      <br>
      Reg No: <input type="text" name="reg_no">
      <br>
      Date: <input type="date" name="od_date">
      <br>
      Time: <input type="time" name="od_time">
      <br>
      Reason: <textarea name="reason"></textarea>
      <br>
      <button type="submit">Submit</button>
    </form>
  </div>
</body>

</html>
