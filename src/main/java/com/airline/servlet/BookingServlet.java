package com.airline.servlet;

import com.airline.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String username = (String) session.getAttribute("user");
        int flightId = Integer.parseInt(request.getParameter("flightId"));
        int requestedSeats = Integer.parseInt(request.getParameter("seats"));
        String passengerName = request.getParameter("passengerName");

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false); // Begin Transaction block

            // Check availability constraints atomically
            String checkQuery = "SELECT ticket_price, available_seats FROM flights WHERE flight_id = ? FOR UPDATE";
            double price = 0;
            int availableSeats = 0;
            
            try (PreparedStatement ps = conn.prepareStatement(checkQuery)) {
                ps.setInt(1, flightId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        price = rs.getDouble("ticket_price");
                        availableSeats = rs.getInt("available_seats");
                    }
                }
            }

            if (availableSeats < requestedSeats) {
                conn.rollback();
                response.sendRedirect("bookTicket.jsp?flightId=" + flightId + "&error=notenoughseats");
                return;
            }

            double totalPrice = price * requestedSeats;

            // Update remaining seats
            String updateFlight = "UPDATE flights SET available_seats = available_seats - ? WHERE flight_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(updateFlight)) {
                ps.setInt(1, requestedSeats);
                ps.setInt(2, flightId);
                ps.executeUpdate();
            }

            // Create booking entry record
            String insertBooking = "INSERT INTO bookings (username, flight_id, passenger_name, seats_booked, total_price) VALUES (?, ?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(insertBooking)) {
                ps.setString(1, username);
                ps.setInt(2, flightId);
                ps.setString(3, passengerName);
                ps.setInt(4, requestedSeats);
                ps.setDouble(5, totalPrice);
                ps.executeUpdate();
            }

            conn.commit(); // Persist Transaction
            response.sendRedirect("viewBookings.jsp?success=true&total=" + totalPrice);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
