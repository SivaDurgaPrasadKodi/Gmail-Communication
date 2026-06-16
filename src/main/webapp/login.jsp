<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.gmailsecurity.UserDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Login Page</title>
<link rel="stylesheet" href="css/style.css">
<script src="js/script.js"></script>
</head>
<body>

<div class="header">
  <h1>SECURITY MAIL COMMUNICATOR</h1>
</div>

<div class="nav">
  <a href="index.jsp">Home</a>
  <a href="register.jsp">Register</a>
  <a href="login.jsp">Login</a>
  <a href="admin.jsp">Admin</a>
</div>

<%
String msg = "";
if(request.getMethod().equalsIgnoreCase("POST")) {
    String email = request.getParameter("un");
    String password = request.getParameter("pwd");

    try {
        ResultSet rs = UserDAO.loginUser(email, password);
        if(rs.next()) {
            session.setAttribute("userEmail", email);
            session.setAttribute("userName", rs.getString("name"));
            session.setAttribute("aesKey", rs.getString("aes_key"));
            UserDAO.logActivity(email, "User Logged In", request.getRemoteAddr());
            response.sendRedirect("dashboard.jsp");
        } else {
            msg = "Invalid Email or Password!";
        }
    } catch(Exception e) {
        msg = "Error: " + e.getMessage();
    }
}
%>

<div class="main">
  <div class="left">
    <h2>WE PROVIDE SECURITY</h2>
    <img src="css/security.png" alt="Security" width="150">
  </div>

  <div class="right">
    <div class="login-box">
      <h3>Login Here</h3>
      <% if(!msg.isEmpty()) { %>
        <p class="error"><%= msg %></p>
      <% } %>
      <form action="login.jsp" method="post" onsubmit="return verify()">
        <table>
          <tr>
            <td>Mail Id:</td>
            <td><input type="text" name="un" id="un" required></td>
          </tr>
          <tr>
            <td>Password:</td>
            <td><input type="password" name="pwd" id="pwd" required></td>
          </tr>
          <tr>
            <td colspan="2">
              <input type="submit" value="Submit">
              <input type="reset" value="Reset">
            </td>
          </tr>
          <tr>
            <td colspan="2">
              <a href="forgotpassword.jsp">Did Not Find Password?</a>
            </td>
          </tr>
        </table>
      </form>
    </div>
  </div>
</div>

<div class="news">
  <marquee>Welcome to Security Mail Communicator - Your emails are protected with AES Encryption!</marquee>
</div>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>