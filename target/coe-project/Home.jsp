<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Date" %>
<%
    Date ld = new Date();
    Integer userCount = (Integer) application.getAttribute("activeUsers");
    String errorMsg = (String) request.getAttribute("errorMessage");
    String successMsg = (String) request.getAttribute("successMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home Page</title>
    <!-- Use Tailwind CSS for simple, utility-first styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            font-family: 'Inter', sans-serif;
        }
        .bg-gradient {
            background-image: linear-gradient(135deg, #f0f4f8 0%, #d9e2ec 100%);
        }
    </style>
</head>
<body class="bg-gray-100 flex items-center justify-center min-h-screen">

    <div class="absolute top-4 right-4 text-right text-gray-600 font-medium">
        <%=ld%>
        <br/>
        Total Users: <span class="text-blue-600 font-bold"><%=userCount != null ? userCount : 0%></span>
    </div>
    
    <div class="bg-white p-8 rounded-xl shadow-lg w-full max-w-md">
        <div class="text-center mb-6">
            <h1 class="text-3xl font-bold text-gray-800">Welcome</h1>
            <p class="text-gray-600">Please log in to continue</p>
        </div>

        <% if (errorMsg != null) { %>
            <div class="bg-red-100 text-red-700 px-4 py-3 mb-4 rounded-lg text-sm">
                <%= errorMsg %>
            </div>
        <% } %>

        <% if (successMsg != null) { %>
            <div class="bg-green-100 text-green-700 px-4 py-3 mb-4 rounded-lg text-sm">
                <%= successMsg %>
            </div>
        <% } %>
        
        <form action="Login" method="post" class="space-y-4">
            <div>
                <label for="username" class="block text-sm font-medium text-gray-700">Hello</label>
                <input type="text" id="username" name="username" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
            </div>
            <div>
                <label for="password" class="block text-sm font-medium text-gray-700">Password</label>
                <input type="password" id="password" name="password" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
            </div>
            <div>
                <input type="submit" value="Login" class="w-full flex justify-center py-2 px-4 border border-transparent rounded-lg shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer">
            </div>
        </form>

        <div class="mt-6 text-center">
            <p class="text-sm text-gray-600">Don't have an account?</p>
            <a href="Register.jsp" class="inline-block mt-2 px-4 py-2 text-sm font-medium text-white bg-green-500 rounded-lg shadow hover:bg-green-600 transition-colors">
                Register Now!
            </a>
        </div>
    </div>

</body>
</html>