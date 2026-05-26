<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.airline.util.DBConnection" %>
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
    <title>Available Flights</title>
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
        th { background-color: #0f172a; color: white; padding: 16px; text-align: left; font-weight: 600; }
        td { padding: 16px; border-bottom: 1px solid #e2e8f0; color: #334155; }
        tr:hover { background-color: #f1f5f9; }
        .book-btn { background-color: #e0f2fe; color: #0369a1; padding: 8px 16px; border-radius: 6px; text-decoration: none; font-weight: 600; font-size: 14px; transition: background 0.2s; }
        .book-btn:hover { background-color: #0284c7; color: white; }
        .delete-btn { background-color: #fee2e2; color: #991b1b; padding: 8px 16px; border-radius: 6px; text-decoration: none; font-weight: 600; font-size: 14px; margin-left: 8px; }
        .delete-btn:hover { background-color: #dc2626; color: white; }
        .nav-links { margin-top: 30px; display: inline-block; color: #64748b; text-decoration: none; font-weight: 600; font-size: 16px; }
        .nav-links:hover { color: #0f172a; }
    </style>
</head>
<body>
    <div class="wrapper">
        <h2>Available Flights Schedule</h2>
        <table>
            <tr>
                <th>ID</th><th>Flight Name</th><th>Source</th><th>Destination</th><th>Price</th><th>Seats Left</th><th>Actions</th>
            </tr>
            <%
                try {
                    Connection conn = DBConnection.getConnection();
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM flights");
                    while (rs.next()) {
                        int flightId = rs.getInt("flight_id");
            %>
                        <tr>
                            <td><strong>#<%= flightId %></strong></td>
                            <td><%= rs.getString("flight_name") %></td>
                            <td><%= rs.getString("source") %></td>
                            <td><%= rs.getString("destination") %></td>
                            <td><span style="color: #16a34a; font-weight: 600;">$<%= rs.getDouble("ticket_price") %></span></td>
                            <td><%= rs.getInt("available_seats") %></td>
                            <td>
                                <a href="bookTicket.jsp?flightId=<%= flightId %>&price=<%= rs.getDouble("ticket_price") %>" class="book-btn">🎟️ Book Flight</a>
                                <% if ("ADMIN".equals(role)) { %>
                                     <a href="FlightServlet?action=delete&id=<%= flightId %>" class="delete-btn">🗑️ Delete</a>
                                <% } %>
                            </td>
                        </tr>
            <%
                    }
                    rs.close();
                    stmt.close();
                    conn.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
        </table>
        <a href="dashboard.jsp" class="nav-links">← Back to Dashboard</a>
    </div>
</body>
</html>
