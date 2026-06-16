<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.gmailsecurity.EmailDAO" %>
<%@ page import="com.gmailsecurity.AESEncryption" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Send Mail</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<%
String userEmail = (String) session.getAttribute("userEmail");
String aesKey = (String) session.getAttribute("aesKey");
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
if(request.getMethod().equalsIgnoreCase("POST")) {
    String receiverEmail = request.getParameter("to");
    String subject = request.getParameter("subject");
    String message = request.getParameter("message");

    try {
        String encryptedMessage = AESEncryption.encrypt(message, aesKey);
        boolean success = EmailDAO.sendEmail(userEmail, receiverEmail, subject, message, encryptedMessage);
        if(success) {
            msg = "Mail Sent Successfully! Message has been encrypted with AES.";
        } else {
            msg = "Failed to send mail. Try again.";
        }
    } catch(Exception e) {
        msg = "Error: " + e.getMessage();
    }
}
%>

<div class="form-container">
  <h2>Send Mail Here</h2>
  <% if(!msg.isEmpty()) { %>
    <p class="msg"><%= msg %></p>
  <% } %>
  <form action="sendmail.jsp" method="post">
    <table>
      <tr>
        <td>Send To:</td>
        <td><input type="text" name="to" size="40" required></td>
      </tr>
      <tr>
        <td>Subject:</td>
        <td><input type="text" name="subject" size="40" required></td>
      </tr>
      <tr>
        <td>Message:</td>
        <td><textarea name="message" rows="6" cols="40" required></textarea></td>
      </tr>
      <tr>
        <td colspan="2">
          <input type="submit" value="Send Mail">
          <input type="reset" value="Reset">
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