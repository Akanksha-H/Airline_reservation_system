<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.airline.util.DBConnection" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp?error=unauthorized");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Bookings</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background-color: #f8fafc; 
            margin: 40px; 
            color: #1e293b; 
        }
        .wrapper { max-width: 1100px; margin: 0 auto; background: white; padding: 40px; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.03); border: 1px solid #e2e8f0; }
        h2 { color: #0f172a; font-size: 32px; font-weight: 700; margin-top: 0; margin-bottom: 25px; }
        table { border-collapse: collapse; width: 100%; background: white; margin-top: 10px; font-size: 16px; border-radius: 8px; overflow: hidden; }
        th { background-color: #334155; color: white; padding: 16px; text-align: left; font-weight: 600; }
        td { padding: 16px; border-bottom: 1px solid #e2e8f0; color: #334155; }
        tr:hover { background-color: #f1f5f9; }
        .success-banner { color: #166534; background-color: #dcfce7; padding: 16px 20px; border-radius: 8px; border: 1px solid #bbf7d0; margin-bottom: 25px; font-weight: 600; font-size: 16px; }
        .nav-links { margin-top: 30px; display: inline-block; color: #64748b; text-decoration: none; font-weight: 600; font-size: 16px; }
        .nav-links:hover { color: #0f172a; }
    </style>
</head>
<body>
    <div class="wrapper">
        <% if (request.getParameter("success") != null) { %>
            <div class="success-banner">
                🎉 success, your seat is booked and total price is $<%= request.getParameter("total") %>
            </div>
        <% } %>

        <h2>Your Booking History Ledger</h2>
        <table>
            <thead>
                <tr>
                    <th>Booking ID</th><th>Flight Name</th><th>Passenger Name</th><th>Seats Booked</th><th>Total Price</th>
                </tr>
            </thead>
            <tbody>
            <%
                try {
                    Connection conn = DBConnection.getConnection();
                    String query = "SELECT b.booking_id, f.flight_name, b.passenger_name, b.seats_booked, b.total_price " +
                                   "FROM bookings b JOIN flights f ON b.flight_id = f.flight_id WHERE b.username = ?";
                    PreparedStatement ps = conn.prepareStatement(query);
                    ps.setString(1, user);
                    ResultSet rs = ps.executeQuery();
                    boolean hasBookings = false;
                    while (rs.next()) {
                        hasBookings = true;
            %>
                        <tr>
                            <td><strong>#<%= rs.getInt("booking_id") %></strong></td>
                            <td><%= rs.getString("flight_name") %></td>
                            <td><%= rs.getString("passenger_name") %></td>
                            <td><%= rs.getInt("seats_booked") %></td>
                            <td><span style="color: #16a34a; font-weight: 600;">$<%= rs.getDouble("total_price") %></span></td>
                        </tr>
            <%
                    }
                    if (!hasBookings) {
            %>
                        <tr><td colspan="5" style="text-align: center; color: #64748b; padding: 30px;">You have no booked flight tickets.</td></tr>
            <%
                    }
                    rs.close();
                    ps.close();
                    conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
            </tbody>
        </table>
        <a href="dashboard.jsp" class="nav-links">← Back to Dashboard</a>
    </div>
</body>
</html>
