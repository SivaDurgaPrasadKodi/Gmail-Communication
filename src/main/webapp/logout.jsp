<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.gmailsecurity.UserDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Logout</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<%
String userEmail = (String) session.getAttribute("userEmail");
if(userEmail != null) {
    try {
        UserDAO.logActivity(userEmail, "User Logged Out", request.getRemoteAddr());
    } catch(Exception e) {
        // log silently
    }
}
session.invalidate();
response.sendRedirect("index.jsp");
%>

</body>
</html>