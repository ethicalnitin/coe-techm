<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.time.LocalTime" %>
    <%
    String name = (String) session.getAttribute("username");
    LocalTime time = (LocalTime) session.getAttribute("loginTime");
    %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome Page</title>
    <!-- Use Tailwind CSS for simple, utility-first styling -->
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            font-family: 'Inter', sans-serif;
            transition: background-color 0.3s ease;
        }
        /* Custom background gradient for a consistent theme */
        .bg-custom-gradient {
            background-image: linear-gradient(135deg, #a7b7c7 0%, #d9e2ec 100%);
        }
        /* Hover effect for the logout button */
        .button-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }
    </style>
</head>
<body class="bg-custom-gradient flex items-center justify-center min-h-screen">

    <!-- Main content card with enhanced shadow and rounded corners -->
    <div class="bg-white p-10 rounded-2xl shadow-2xl w-full max-w-sm text-center transform transition-transform duration-300 hover:scale-105">
        <div class="text-center mb-8">
            <h1 class="text-4xl font-extrabold text-gray-800">Welcome, <%=name%>!</h1>
        </div>
        
        <!-- Display login time with clear text and styling -->
        <p class="text-lg text-gray-600 mb-8">
            You are logged in since: <span class="font-bold text-blue-600"><%=time%></span>
        </p>

        <!-- "Log out" button styled consistently with the previous pages -->
        <a href="Logout.jsp" class="inline-block mt-4 px-6 py-3 text-sm font-bold text-white bg-red-600 rounded-full shadow-lg hover:bg-red-700 transition-all duration-200 button-hover">
            Log Out
        </a>
    </div>

</body>
</html>
