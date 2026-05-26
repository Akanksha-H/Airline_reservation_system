<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (user == null) {
        response.sendRedirect("login.jsp?error=unauthorized");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(rgba(255, 255, 255, 0.7), rgba(241, 245, 249, 0.75)), url('https://unsplash.com') no-repeat center center fixed; 
            background-size: cover;
            margin: 0; 
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #1e293b;
        }
        .panel { 
            background: rgba(255, 255, 255, 0.96); 
            padding: 40px; 
            border-radius: 16px; 
            width: 100%;
            max-width: 520px; 
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.06); 
            border: 1px solid rgba(255, 255, 255, 0.8);
        }
        h2 { color: #0f172a; margin-top: 0; font-size: 32px; font-weight: 700; margin-bottom: 5px; }
        .subtitle { color: #64748b; font-size: 16px; margin-bottom: 30px; }
        h3 { border-bottom: 2px solid #e2e8f0; padding-bottom: 10px; color: #334155; font-size: 18px; text-transform: uppercase; letter-spacing: 0.5px; }
        ul { list-style-type: none; padding: 0; margin: 20px 0; }
        li { margin: 16px 0; }
        .nav-card { 
            display: block; 
            padding: 16px 20px; 
            background-color: #f8fafc; 
            border: 1px solid #e2e8f0; 
            border-radius: 10px; 
            color: #0284c7; 
            text-decoration: none; 
            font-weight: 600; 
            font-size: 18px; 
            transition: all 0.2s ease-in-out;
        }
        .nav-card:hover { 
            background-color: #f0fdf4; 
            border-color: #bbf7d0; 
            color: #16a34a; 
            transform: translateX(4px); 
        }
        .admin-link { color: #b45309; }
        .admin-link:hover { background-color: #fffbeb; border-color: #fde68a; color: #d97706; }
        .logout { color: #dc2626; border-color: #fee2e2; background-color: #fff5f5; text-align: center; margin-top: 30px; }
        .logout:hover { background-color: #fee2e2; color: #991b1b; border-color: #fca5a5; transform: none; }
    </style>
</head>
<body>
    <div class="panel">
        <h2>Hello, <%= user %> 👋</h2>
        <div class="subtitle">Welcome back to your flight operations panel</div>
        
        <h3>Available Services</h3>
        <ul>
            <li><a href="viewFlights.jsp" class="nav-card">✈️ View & Book Flights</a></li>
            <li><a href="viewBookings.jsp" class="nav-card">📋 My Booking History Ledger</a></li>
            
            <% if ("ADMIN".equals(role)) { %>
                <li><a href="addFlight.jsp" class="nav-card admin-link">🛠️ Admin Tools: Add New Flight</a></li>
            <% } %>
            
            <li><a href="logout.jsp" class="nav-card logout">🚪 Log Out Safely</a></li>
        </ul>
    </div>
</body>
</html>
