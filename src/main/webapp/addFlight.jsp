<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    if (session.getAttribute("user") == null || !"ADMIN".equals(role)) {
        response.sendRedirect("login.jsp?error=unauthorized");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - Flight Management</title>
    <style>
        body { 
            font-family: 'Helvetica Neue', Arial, sans-serif; 
            background: linear-gradient(rgba(15, 23, 42, 0.85), rgba(15, 23, 42, 0.85)), url('https://unsplash.com') no-repeat center center fixed; 
            background-size: cover; 
            margin: 0; 
            height: 100vh; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            color: #fff;
        }
        form { background: rgba(30, 41, 59, 0.9); backdrop-filter: blur(10px); padding: 40px; border-radius: 12px; border: 1px solid rgba(244, 162, 97, 0.3); min-width: 420px; box-shadow: 0 15px 35px rgba(0,0,0,0.5); box-sizing: border-box; }
        h2 { color: #f4a261; margin-top: 0; margin-bottom: 25px; font-size: 28px; text-align: center; border-bottom
