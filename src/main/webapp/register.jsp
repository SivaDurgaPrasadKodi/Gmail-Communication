<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="com.gmailsecurity.UserDAO" %>
<%@ page import="com.gmailsecurity.AESEncryption" %>
<%@ page import="com.gmailsecurity.EmailSender" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Registration Page</title>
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
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("pwd");
    String repassword = request.getParameter("repwd");
    String dob = request.getParameter("dob");
    String profession = request.getParameter("profession");
    String phone = request.getParameter("phone");
    String captchaInput = request.getParameter("captcha");
    String captchaSession = (String) session.getAttribute("captcha");

    if(!password.equals(repassword)) {
        msg = "Passwords do not match!";
    } else if(!captchaInput.equals(captchaSession)) {
        msg = "Invalid CAPTCHA!";
    } else {
        try {
            String aesKey = AESEncryption.generateKey();
            boolean success = UserDAO.registerUser(name, email, password, dob, profession, phone, aesKey);
            if(success) {
                EmailSender.sendSecretKey(email, name, aesKey);
                UserDAO.logActivity(email, "User Registered", request.getRemoteAddr());
                msg = "Registration Successful! Your secret key has been sent to your Gmail. Please check your inbox.";
            } else {
                msg = "Registration Failed. Try again.";
            }
        } catch(Exception e) {
            msg = "Error: " + e.getMessage();
        }
    }
}

String captcha = String.valueOf((int)(Math.random() * 9000) + 1000);
session.setAttribute("captcha", captcha);
%>

<div class="form-container">
  <h2>Register Here</h2>
  <% if(!msg.isEmpty()) { %>
    <p class="msg"><%= msg %></p>
  <% } %>
  <form action="register.jsp" method="post">
    <table>
      <tr><td>Name:</td><td><input type="text" name="name" required></td></tr>
      <tr><td>Email:</td><td><input type="text" name="email" required></td></tr>
      <tr><td>Password:</td><td><input type="password" name="pwd" required></td></tr>
      <tr><td>Re-Password:</td><td><input type="password" name="repwd" required></td></tr>
      <tr><td>DOB:</td><td><input type="date" name="dob" required></td></tr>
      <tr>
        <td>Profession:</td>
        <td>
          <select name="profession">
            <option>--Select--</option>
            <option>Student</option>
            <option>Engineer</option>
            <option>Doctor</option>
            <option>Teacher</option>
            <option>Other</option>
          </select>
        </td>
      </tr>
      <tr><td>Phone:</td><td><input type="text" name="phone" required></td></tr>
      <tr>
        <td>Enter the Below Code:</td>
        <td>
          <div class="captcha"><%= captcha %></div>
          <input type="text" name="captcha" required>
        </td>
      </tr>
      <tr>
        <td colspan="2">
          <input type="submit" value="Submit">
        </td>
      </tr>
    </table>
  </form>
</div>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>