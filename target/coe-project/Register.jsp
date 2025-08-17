<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
    String errormsg = (String) request.getAttribute("errorMessage");
    %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>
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
        /* Hover effect for the login button */
        .register-btn-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }
    </style>
</head>
<body class="bg-custom-gradient flex items-center justify-center min-h-screen">

    <!-- Main content card with enhanced shadow and rounded corners -->
    <div class="bg-white p-10 rounded-2xl shadow-2xl w-full max-w-sm transform transition-transform duration-300 hover:scale-105">
        <div class="text-center mb-8">
            <h1 class="text-4xl font-extrabold text-gray-800">Register Now</h1>
            <p class="text-gray-600 mt-2">Create your new account</p>
        </div>

        <% if (errormsg != null) { %>
            <div class="bg-red-100 text-red-700 px-4 py-3 mb-4 rounded-lg text-sm font-medium">
                <%= errormsg %>
            </div>
        <% } %>

        <form action="Register" method="post" class="space-y-6">
            <div>
                <label for="username" class="block text-sm font-semibold text-gray-700 mb-1">Username</label>
                <input type="text" id="username" name="username" class="w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
            </div>
            <div>
                <label for="password" class="block text-sm font-semibold text-gray-700 mb-1">Password</label>
                <input type="password" id="password" name="password" class="w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
            </div>
            <div>
                <label for="cpassword" class="block text-sm font-semibold text-gray-700 mb-1">Confirm Password</label>
                <input type="password" id="cpassword" name="cpassword" class="w-full px-4 py-2 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
            </div>
            <div>
                <input type="submit" value="Register" class="w-full py-3 px-4 rounded-lg text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer register-btn-hover transition-all duration-200">
            </div>
        </form>

        <div class="mt-8 text-center">
            <a href="Home.jsp" class="text-sm font-medium text-blue-600 hover:text-blue-800">
                Go back to Login
            </a>
        </div>
    </div>

</body>
</html>