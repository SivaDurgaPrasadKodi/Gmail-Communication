<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.gmailsecurity.UserDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Search Key</title>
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

<%
String msg = "";
String secretKey = "";
if(request.getMethod().equalsIgnoreCase("POST")) {
    String password = request.getParameter("pwd");
    try {
        ResultSet rs = UserDAO.loginUser(userEmail, password);
        if(rs.next()) {
            secretKey = rs.getString("aes_key");
            UserDAO.logActivity(userEmail, "Retrieved Secret Key", request.getRemoteAddr());
        } else {
            msg = "Invalid Password!";
        }
    } catch(Exception e) {
        msg = "Error: " + e.getMessage();
    }
}
%>

<div class="form-container">
  <h2>Get Your Secret Key</h2>
  <% if(!msg.isEmpty()) { %>
    <p class="error"><%= msg %></p>
  <% } %>
  <form action="searchkey.jsp" method="post">
    <table>
      <tr>
        <td>Enter Your Password to Get Secret Key:</td>
        <td><input type="password" name="pwd" required></td>
      </tr>
      <tr>
        <td colspan="2">
          <input type="submit" value="Submit">
        </td>
      </tr>
    </table>
  </form>
  <% if(!secretKey.isEmpty()) { %>
    <br>
    <p class="msg">Your Secret Key is: <b><%= secretKey %></b></p>
  <% } %>
</div>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>