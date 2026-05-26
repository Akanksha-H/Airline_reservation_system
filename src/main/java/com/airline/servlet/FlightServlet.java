package com.airline.servlet;

import com.airline.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/FlightServlet")
public class FlightServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        try (Connection conn = DBConnection.getConnection()) {
            if ("add".equals(action)) {
                String query = "INSERT INTO flights (flight_name, source, destination, ticket_price, available_seats) VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(query)) {
                    ps.setString(1, request.getParameter("flightName"));
                    ps.setString(2, request.getParameter("source"));
                    ps.setString(3, request.getParameter("destination"));
                    ps.setDouble(4, Double.parseDouble(request.getParameter("price")));
                    ps.setInt(5, Integer.parseInt(request.getParameter("seats")));
                    ps.executeUpdate();
                }
                response.sendRedirect("FlightServlet?action=view");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        try (Connection conn = DBConnection.getConnection()) {
            if ("delete".equals(action)) {
                String query = "DELETE FROM flights WHERE flight_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(query)) {
                    ps.setInt(1, Integer.parseInt(request.getParameter("id")));
                    ps.executeUpdate();
                }
                response.sendRedirect("viewFlights.jsp");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
