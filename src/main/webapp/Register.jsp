<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
    String errormsg=(String)request.getAttribute("errorMessage");
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<p><%=errormsg %>

<form action="Register" method="post">
Username :<input type="text" name="username"/>
Password:<input type="password" name="password"/>
Confirm Password:<input type="password" name="cpassword"/>
<input type="submit" value="login">
</form>

</body>
</html>