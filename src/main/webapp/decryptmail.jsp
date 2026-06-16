<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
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
String decryptedMsg = "";
String errorMsg = "";
if(request.getMethod().equalsIgnoreCase("POST")) {
    String encryptedMsg = request.getParameter("encryptedMsg");
    String privateKey = request.getParameter("privateKey");
    try {
        decryptedMsg = AESEncryption.decrypt(encryptedMsg, privateKey);
    } catch(Exception e) {
        errorMsg = "Decryption Failed! Invalid key or message.";
    }
}
%>

<div class="form-container">
  <h2>Decrypt Mail</h2>
  <% if(!errorMsg.isEmpty()) { %>
    <p class="error"><%= errorMsg %></p>
  <% } %>
  <form action="decryptmail.jsp" method="post">
    <table>
      <tr>
        <td>Encrypted Msg:</td>
        <td><textarea name="encryptedMsg" rows="4" cols="40" required></textarea></td>
      </tr>
      <tr>
        <td>PrivateKey:</td>
        <td><input type="text" name="privateKey" size="40" required></td>
      </tr>
      <tr>
        <td colspan="2">
          <input type="submit" value="Decrypt">
          <input type="reset" value="Reset">
        </td>
      </tr>
    </table>
  </form>
  <% if(!decryptedMsg.isEmpty()) { %>
    <br>
    <p class="msg">Message: <b><%= decryptedMsg %></b></p>
  <% } %>
</div>

<div class="footer">
  <p>Security Mail Communicator &copy; 2026</p>
</div>

</body>
</html>