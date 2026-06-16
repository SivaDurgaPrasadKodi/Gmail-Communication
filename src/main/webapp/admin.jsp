<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.gmailsecurity.UserDAO" %>
<%@ page import="com.gmailsecurity.EmailDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Panel</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="header">
  <h1>SECURITY MAIL COMMUNICATOR</h1>
  <p>Admin Panel</p>
</div>

<div class="nav">
  <a href="index.jsp">Home</a>
  <a href="admin.jsp">Admin</a>
  <a href="logout.jsp">Logout</a>
</div>

<%
String adminUser = (String) session.getAttribute("adminUser");
if(request.getMethod().equalsIgnoreCase("POST")) {
    String adminEmail = request.getParameter("adminEmail");
    String adminPwd = request.getParameter("adminPwd");
    if(adminEmail.equals("admin@gmail.com") && adminPwd.equals("admin123")) {
        session.setAttribute("adminUser", adminEmail);
        adminUser = adminEmail;
    } else {
        out.println("<p class='error'>Invalid Admin Credentials!</p>");
    }
}

if(adminUser == null) {
%>
  <div class="form-container">
    <h2>Admin Login</h2>
    <form action="admin.jsp" method="post">
      <table>
        <tr>
          <td>Admin Email:</td>
          <td><input type="text" name="adminEmail" required></td>
        </tr>
        <tr>
          <td>Password:</td>
          <td><input type="password" name="adminPwd" required></td>
        </tr>
        <tr>
          <td colspan="2">
            <input type="submit" value="Login">
          </td>
        </tr>
      </table>
    </form>
  </div>
<%
} else {
%>
  <div class="form-container">
    <h2>All Registered Users</h2>
    <table class="email-table">
      <tr>
        <th>#</th>
        <th>Name</th>
        <th>Email</th>
        <th>Profession</th>
        <th>Phone</th>
        <th>Registered On</th>
      </tr>
      <%
      try {
          ResultSet rs = UserDAO.getAllUsers();
          int count = 1;
          while(rs.next()) {
      %>
      <tr>
        <td><%= count++ %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("profession") %></td>
        <td><%= rs.getString("phone") %></td>
        <td><%= rs.getTimestamp("created_at") %></td>
      </tr>
      <%
          }
      } catch(Exception e) {
          out.println("Error: " + e.getMessage());
      }
      %>
    </table>

    <h2>All Emails</h2>
    <table class="email-table">
      <tr>
        <th>#</th>
        <th>From</th>
        <th>To</th>
        <th>Subject</th>
        <th>Sent At</th>
      </tr>
      <%
      try {
          ResultSet rs2 = EmailDAO.getAllEmails();
          int count2 = 1;
          while(rs2.next()) {
      %>
      <tr>
        <td><%= count2++ %></td>
        <td><%= rs2.getString("sender_email") %></td>
        <td><%= rs2.getString("receiver_email") %></td>
        <td><%= rs2.getString("subject") %></td>
        <td><%= rs2.getTimestamp("sent_at") %></td>
      </tr>
      <%
          }
      } catch(Exception e) {
          out.println("Error: " + e.getMessage());
      }
      %>
    </table>
  </div>
<%
}
%>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>