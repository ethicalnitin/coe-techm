<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.time.*"
    %>
<%
    // Retrieve the login time from the session
    LocalTime loginTime = (LocalTime) session.getAttribute("loginTime");
    
    // Invalidate the session to log the user out
    session = request.getSession(false);
    session.invalidate();

    // Calculate the duration of the session if loginTime exists
    long minutes = 0;
    long seconds = 0;
    if (loginTime != null) {
        Duration dur = Duration.between(loginTime, LocalTime.now());
        minutes = dur.toMinutes();
        seconds = dur.getSeconds() % 60;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout</title>
    <!-- Use Tailwind CSS for a simple and modern look -->
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            font-family: 'Inter', sans-serif;
        }
        /* Custom background gradient for a consistent theme */
        .bg-custom-gradient {
            background-image: linear-gradient(135deg, #a7b7c7 0%, #d9e2ec 100%);
        }
        /* Hover effect for the button to add a subtle interaction */
        .button-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }
    </style>
</head>
<body class="bg-custom-gradient flex items-center justify-center min-h-screen">

    <!-- Main content card with enhanced shadow and rounded corners -->
    <div class="bg-white p-10 rounded-2xl shadow-2xl w-full max-w-sm text-center">
        <h1 class="text-4xl font-extrabold text-gray-800 mb-4">You have been logged out.</h1>
        
        <!-- Display session duration with clear text and styling -->
        <p class="text-lg text-gray-600 mb-8">
            Thank you for using our website! You were logged in for 
            <span class="font-bold text-blue-600"><%=minutes%></span> minutes and 
            <span class="font-bold text-blue-600"><%=seconds%></span> seconds.
        </p>

        <!-- "Go to Home" button styled consistently with the previous page -->
        <a href="Home.jsp" class="inline-block mt-4 px-6 py-3 text-sm font-bold text-white bg-green-600 rounded-full shadow-lg hover:bg-green-700 transition-all duration-200 button-hover">
            Go to Home
        </a>
    </div>

</body>
</html>