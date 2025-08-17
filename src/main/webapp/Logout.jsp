<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.time.*"
    %>
    <%
    LocalTime loginTime=(LocalTime)session.getAttribute("loginTime");
    
    session=request.getSession(false);

    Duration dur=Duration.between(loginTime,LocalTime.now());
    long minutes = dur.toMinutes();
    long seconds = dur.getSeconds() % 60;
    
   
    
    session.invalidate();
    
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout page</title>
</head>
<body>
<p>Thankyou for using our website,you were logged in for <%=minutes%> minutes and <%=seconds%> seconds</p>
<a href="Home.jsp">Go to Home</a>
</body>
</html>