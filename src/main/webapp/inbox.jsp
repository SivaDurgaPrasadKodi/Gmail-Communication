<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.gmailsecurity.EmailDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Inbox</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<%
String userEmail = (String) session.getAttribute("userEmail");
if(userEmail == null) {
    response.sendRedirect("index.jsp");
    return;
}
%>

<div class="header">
  <h1>SECURITY MAIL COMMUNICATOR</h1>
  <p>Welcome, <%= userEmail %></p>
</div>

<div class="nav">
  <a href="sendmail.jsp">SendMail</a>
  <a href="searchkey.jsp">SearchKey</a>
  <a href="decryptmail.jsp">DecryptMail</a>
  <a href="logout.jsp">SignOut</a>
</div>

<div class="form-container">
  <h2>Your Inbox</h2>
  <table class="email-table">
    <tr>
      <th>#</th>
      <th>From</th>
      <th>Subject</th>
      <th>Date</th>
      <th>Action</th>
    </tr>
    <%
    try {
        ResultSet rs = EmailDAO.getInbox(userEmail);
        int count = 1;
        while(rs.next()) {
    %>
    <tr>
      <td><%= count++ %></td>
      <td><%= rs.getString("sender_email") %></td>
      <td><%= rs.getString("subject") %></td>
      <td><%= rs.getTimestamp("sent_at") %></td>
      <td>
        <a href="decryptmail.jsp?id=<%= rs.getInt("id") %>">Decrypt</a>
      </td>
    </tr>
    <%
        }
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
    %>
  </table>
</div>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>