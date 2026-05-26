<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp?error=unauthorized");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Ticket</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(rgba(255, 255, 255, 0.65), rgba(240, 244, 248, 0.7)), url('https://unsplash.com') no-repeat center center fixed; 
            background-size: cover;
            margin: 0; 
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #1e293b; 
        }
        form { 
            background: rgba(255, 255, 255, 0.95); 
            padding: 40px; 
            border-radius: 16px; 
            width: 100%;
            max-width: 460px; 
            box-shadow: 0 10px 25px rgba(15, 23, 42, 0.08); 
            border: 1px solid rgba(255, 255, 255, 0.8);
        }
        h2 { color: #0284c7; margin-top: 0; font-size: 26px; font-weight: 700; margin-bottom: 25px; text-align: center; }
        .label-text { font-size: 15px; font-weight: 600; color: #64748b; display: block; margin-bottom: 4px; }
        input[type="text"], input[type="number"] { width: 100%; padding: 14px; margin: 4px 0 20px 0; box-sizing: border-box; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 16px; background-color: #f8fafc; transition: all 0.3s; }
        input[type="text"]:focus, input[type="number"]:focus { border-color: #0284c7; background-color: #fff; outline: none; box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15); }
        input[type="submit"] { background: linear-gradient(135deg, #0284c7, #0369a1); color: white; padding: 14px; border: none; border-radius: 8px; cursor: pointer; font-size: 16px; font-weight: 700; width: 100%; box-shadow: 0 4px 12px rgba(2, 132, 199, 0.2); transition: all 0.3s; }
        input[type="submit"]:hover { transform: translateY(-1px); box-shadow: 0 6px 16px rgba(2, 132, 199, 0.3); }
        .cancel-link { color: #64748b; text-decoration: none; font-weight: 600; display: block; margin-top: 20px; text-align: center; font-size: 15px; }
        .cancel-link:hover { color: #0f172a; }
        .error { color: #b91c1c; background-color: #fee2e2; padding: 12px; border-radius: 8px; border: 1px solid #fca5a5; margin-bottom: 20px; font-size: 14px; text-align: center; font-weight: 500; }
    </style>
</head>
<body>
    <form action="BookingServlet" method="post">
        <h2>🎟️ Seat Reservation</h2>
        <% if ("notenoughseats".equals(request.getParameter("error"))) { %>
            <div class="error">Allocation failed: Requested seats unavailable.</div>
        <% } %>
        
        <input type="hidden" name="flightId" value="<%= request.getParameter("flightId") %>">
        
        <span class="label-text">Passenger Full Name</span>
        <input type="text" name="passengerName" required>
        
        <span class="label-text">Number of Seats</span>
        <input type="number" name="seats" min="1" value="1" required>
        
        <input type="submit" value="Confirm Booking">
        <a href="viewFlights.jsp" class="cancel-link">❌ Cancel and Go Back</a>
    </form>
</body>
</html>
