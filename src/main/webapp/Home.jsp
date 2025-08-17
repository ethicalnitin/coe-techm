<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.Date" %>
   <%
    Date ld = new Date();
    Integer userCount = (Integer) application.getAttribute("activeUsers");
    String errorMsg = (String) request.getAttribute("errorMessage");
    String successMsg = (String) request.getAttribute("successMessage");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>
</head>
<body>
<div class="date" style="text-align:right">
<%=ld%>
<br/>
Total user:<%=userCount %>
</div>

<%  if (errorMsg != null) {
%>
    <p style="color:red;"><%= errorMsg %></p>
<%
    }
%>
<%  if (successMsg != null) {
%>
    <p style="color:green;"><%= successMsg %></p>
<%
    }
%>
<form action="Login" method="post">
Username :<input type="text" name="username"/>
Password:<input type="password" name="password"/>
<input type="submit" value="login">
</form>

<div style="margin-top:20px">
<a href="Register.jsp">Register Now!!</a>
</div>

</body>
</html>