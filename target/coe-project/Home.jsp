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
            transition: background-color 0.3s ease;
        }
        /* Custom background gradient for a more polished look */
        .bg-custom-gradient {
            background-image: linear-gradient(135deg, #a7b7c7 0%, #d9e2ec 100%);
        }
        /* Hover effect for the login button */
        .login-btn-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }
        /* Hover effect for the register link */
        .register-link-hover:hover {
            transform: scale(1.05);
        }
    </style>
</head>
<body class="bg-custom-gradient flex items-center justify-center min-h-screen">

    <!-- Information banner with subtle absolute positioning -->
    <div class="absolute top-6 right-6 text-right text-gray-700 font-medium opacity-80">
        <%=ld%>
        <br/>
        Total Users: <span class="text-blue-800 font-bold text-lg"><%=userCount != null ? userCount : 0%></span>
    </div>
    
    <!-- Main content card with enhanced shadow and rounded corners -->
    <div class="bg-white p-10 rounded-2xl shadow-2xl w-full max-w-sm transform transition-transform duration-300 hover:scale-105">
        <div class="text-center mb-8">
            <h1 class="text-4xl font-extrabold text-gray-800">Welcome</h1>
            <p class="text-gray-600 mt-2">Please log in to continue</p>
        </div>

        <% if (errorMsg != null) { %>
            <div class="bg-red-100 text-red-700 px-4 py-3 mb-4 rounded-lg text-sm font-medium">
                <%= errorMsg %>
            </div>
        <% } %>

        <% if (successMsg != null) { %>
            <div class="bg-green-100 text-green-700 px-4 py-3 mb-4 rounded-lg text-sm font-medium">
                <%= successMsg %>
            </div>
        <% } %>
        
        <form action="Login" method="post" class="space-y-6">
            <div>
                <label for="username" class="block text-sm font-semibold text-gray-700 mb-1">Username</label>
                <input type="text" id="username" name="username" class="w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
            </div>
            <div>
                <label for="password" class="block text-sm font-semibold text-gray-700 mb-1">Password</label>
                <input type="password" id="password" name="password" class="w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
            </div>
            <div>
                <input type="submit" value="Login" class="w-full py-3 px-4 rounded-lg text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer login-btn-hover transition-all duration-200">
            </div>
        </form>

        <div class="mt-8 text-center">
            <p class="text-sm text-gray-600">Don't have an account?</p>
            <a href="Register.jsp" class="inline-block mt-3 px-6 py-2 text-sm font-bold text-white bg-green-600 rounded-full shadow-lg hover:bg-green-700 transition-all duration-200 register-link-hover">
                Register Now!
            </a>
        </div>
    </div>

</body>
</html>