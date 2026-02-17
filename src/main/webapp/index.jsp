<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head><title>Login</title>
<style type="text/css">

/* New */

/* RESET AND BASE STYLES */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

/* BODY */
body {
  background-image: url("Image/Back.jpg");
  background-size: cover;
  background-repeat: no-repeat;
  background-position: center center;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100vh;
  margin: 0;
  padding-top: 80px;   /* Prevent header overlap */
  padding-bottom: 60px; /* Prevent footer overlap */
}

/* HEADER */
.main-header {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  background-color: #002B5B;
  color: white;
  padding: 15px 80px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  z-index: 1000;
}

.logo {
  font-size: 1.5rem;
  font-weight: bold;
}

.nav-links a {
  color: white;
  text-decoration: none;
  margin-left: 30px;
  font-weight: 600;
  transition: opacity 0.3s ease, color 0.3s ease;
}

.nav-links a:hover {
  color: #D4AF37;
  opacity: 0.7;
}

.Register{
  background-color: #e60000;
  padding:4px 12px;
  border-radius: 4px;
}


/* FOOTER */
.main-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  width: 100%;
  background-color: #002B5B;
  color: white;
  text-align: center;
  padding: 12px 0;
  font-size: 0.9rem;
  z-index: 500;
}

.main-footer a {
  color: #ffd700;
  text-decoration: none;
}

.main-footer a:hover {
  text-decoration: underline;
}

/* FORM STYLES */
h1 {
  color: #FFFFFF;
  margin-bottom: 15px;
  text-align: center;
}

p{
text-align: center;
margin-bottom: px;
padding: 10

}

form {
  background-color:#fff;
  opacity: 1;
  padding: 30px 30px;
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  width: 400px 350px;
  max-width: 100%;
  align-items:center;
}

form input[type="text"],
form input[type="password"],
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
  cur
  }
  


</style>

</head>
<body>



<!-- new  -->

<!-- Header -->
  <header class="main-header">
    <div class="logo">OD Management System</div>
    <nav class="nav-links">
      <a href="home.html">Dashboard</a>	
     
      <a href="reports.html">Reports</a>
      <a href="settings.html">Settings</a>
      <a href="register.jsp" class="Register">Register</a>
    </nav>
  </header>
  
<!-- new -->


  <!-- Main Content -->
  
  
  
  <main>

<h1>Login</h1>
<!--value="${param.registered}"-- /> <!-- optional -->
<form action="LoginServlet" method="post">
  Enter Roll No: <input type="text" name="username" required>
  <br>
  
  Password: <input type="password" name="password" required>
  <br>
  
  Role:
  <select name="role">
    <option value="student">Student</option>
    <option value="teacher">Teacher</option>
  </select>
  <br>

  <button type="submit">Login</button>
</form>
<p>
  <a href="forgot.jsp">Forgot Password?</a>
</p>
<% if ("1".equals(request.getParameter("error"))) { %>
  <p style="color:red">Invalid login. Try again.</p>
<% } %>
<% if ("1".equals(request.getParameter("registered"))) { %>
  <p style="color:yellow">Registered successfully. Login now.</p>
<% } %>
<% if ("1".equals(request.getParameter("reset"))) { %>
  <p style="color:yellow">Password reset successful.</p>
<% } %>

</main>

<!-- new -->

  <!-- Footer -->
  <footer class="main-footer">
    <p>&copy; 2025 OD Management System. All rights reserved.</p>
    <p>Contact: <a href="mailto:help.softveda@gmail.com">help.softveda@gmail.com</a></p>
  </footer>

<!-- new -->

</body>
</html>
