<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html><head><title>Register</title>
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
  padding: 50px 40px;
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  width: 300px;
}


form input[type="password"],
form input[type="email"],
form input[type="text"],
form input[type="text"],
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
  display: inline-block;
  transition: transform 0.3s ease, color 0.3s ease;
  color: black; 
}

.hover-effect:hover {
  transform: scale(1.5); 
  color: red;            
}


</style>

</head>
<body>
<h2>Student Registration</h2>
<form action="RegisterServlet" method="post">
  Name: <input type="text" name="name" required>
  <br>
  Roll No: <input type="text" name="roll_no" required>
  <br>
  Reg No: <input type="text" name="reg_no">
  <br>
  Email: <input type="email" name="email" type="email">
  <br>
  Password: <input type="password" name="password" required>
  <br>
  <button type="submit">Register</button>
</form>
<p><a href="index.jsp">Back to Login</a></p>
</body>
</html>
