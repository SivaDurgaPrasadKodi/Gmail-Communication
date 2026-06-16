<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Security Mail Communicator</title>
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

<div class="main">
  <div class="left">
    <h2>WE PROVIDE SECURITY</h2>
    <p>Our system provides end-to-end AES encrypted email communication.</p>
    <p>All emails are encrypted before sending and can only be decrypted by the receiver.</p>
    <p>Register with your Gmail account to get your personal encryption key.</p>
  </div>

  <div class="right">
    <div class="login-box">
      <h3>Login Here</h3>
      <form action="login.jsp" method="post" onsubmit="return verify()">
        <table>
          <tr>
            <td>Mail Id:</td>
            <td><input type="text" name="un" id="un"></td>
          </tr>
          <tr>
            <td>Password:</td>
            <td><input type="password" name="pwd" id="pwd"></td>
          </tr>
          <tr>
            <td colspan="2">
              <input type="submit" value="Submit">
              <input type="reset" value="Reset">
            </td>
          </tr>
          <tr>
            <td colspan="2"><a href="forgotpassword.jsp">Did Not Find Password?</a></td>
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