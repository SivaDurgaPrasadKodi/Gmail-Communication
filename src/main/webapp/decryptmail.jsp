<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.gmailsecurity.EmailDAO" %>
<%@ page import="com.gmailsecurity.AESEncryption" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Decrypt Mail</title>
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
  <a href="inbox.jsp">SearchMail</a>
  <a href="decryptmail.jsp">DecryptMail</a>
  <a href="logout.jsp">SignOut</a>
</div>

<div class="form-container">
  <h2>Decrypt Mail</h2>

<%
String emailId = request.getParameter("id");
if(emailId != null) {
    try {
        ResultSet rs = EmailDAO.getEmailById(Integer.parseInt(emailId));
        if(rs.next()) {
            String encryptedMsg = rs.getString("encrypted_message");
            String senderEmail = rs.getString("sender_email");
            String subject = rs.getString("subject");
            String sentAt = rs.getTimestamp("sent_at").toString();

            // Decrypt using sender's key - for demo we use current user's key
            String decryptedMsg = "";
            try {
                decryptedMsg = AESEncryption.decrypt(encryptedMsg, aesKey);
            } catch(Exception ex) {
                decryptedMsg = "Cannot decrypt - key mismatch. Encrypted: " + encryptedMsg;
            }
%>
  <table class="email-table">
    <tr><td><b>From:</b></td><td><%= senderEmail %></td></tr>
    <tr><td><b>Subject:</b></td><td><%= subject %></td></tr>
    <tr><td><b>Date:</b></td><td><%= sentAt %></td></tr>
    <tr><td><b>Encrypted Message:</b></td><td><%= encryptedMsg %></td></tr>
    <tr><td><b>Decrypted Message:</b></td><td><%= decryptedMsg %></td></tr>
  </table>
<%
        }
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
} else {
%>
  <p>No email selected. Go to <a href="inbox.jsp">Inbox</a> to select an email.</p>
<%
}
%>
</div>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>