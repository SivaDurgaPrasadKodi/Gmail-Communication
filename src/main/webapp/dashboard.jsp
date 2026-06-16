<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.gmailsecurity.EmailDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Dashboard</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<%
String userEmail = (String) session.getAttribute("userEmail");
String userName = (String) session.getAttribute("userName");
if(userEmail == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>

<div class="header">
  <h1>SECURITY MAIL COMMUNICATOR</h1>
  <p>Welcome, <%= userName %> | <%= userEmail %></p>
</div>

<div class="nav">
  <a href="sendmail.jsp">SendMail</a>
  <a href="inbox.jsp">SearchMail</a>
  <a href="decryptmail.jsp">DecryptMail</a>
  <a href="logout.jsp">SignOut</a>
</div>

<div class="dashboard-container">
  <h2>Welcome to Your Secure Dashboard</h2>
  <p>Your emails are protected with AES-128 Encryption.</p>

  <div class="dashboard-cards">
    <div class="card" onclick="location.href='sendmail.jsp'">
      <h3>📧 Send Mail</h3>
      <p>Send encrypted emails securely</p>
    </div>
    <div class="card" onclick="location.href='inbox.jsp'">
      <h3>📥 Inbox</h3>
      <p>View your received emails</p>
    </div>
    <div class="card" onclick="location.href='decryptmail.jsp'">
      <h3>🔓 Decrypt Mail</h3>
      <p>Decrypt received encrypted emails</p>
    </div>
    <div class="card" onclick="location.href='logout.jsp'">
      <h3>🚪 Logout</h3>
      <p>Sign out securely</p>
    </div>
  </div>
</div>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>