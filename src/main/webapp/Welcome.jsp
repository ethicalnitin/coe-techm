<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.time.LocalTime" %>
    <%
    
    String name=(String)session.getAttribute("username");
    LocalTime time=(LocalTime)session.getAttribute("loginTime");
	
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome Page</title>
</head>
<body>
<p>Welcome <%=name%>,you logged in at: <%=time %></p>

<a href="Logout.jsp">log out</a>

</body>
</html>