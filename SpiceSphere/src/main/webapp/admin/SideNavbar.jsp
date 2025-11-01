<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%
    // Check if admin is logged in
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equalsIgnoreCase("admin")){
        response.sendRedirect("../Account.jsp?msg=Please+login+as+admin");
        return;
    }
%>

<!-- Font Awesome CDN -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
.admin-sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 220px;
    height: 100%;
    background: #e17a00;
    color: white;
    padding-top: 30px;
    font-family: 'Poppins', sans-serif;
}

.admin-sidebar h2 {
    text-align: center;
    margin-bottom: 30px;
    font-size: 22px;
}

.admin-sidebar a {
    display: flex;
    align-items: center;
    gap: 10px; /* space between icon and text */
    color: white;
    padding: 15px 20px;
    text-decoration: none;
    font-size: 16px;
    transition: 0.3s;
}

.admin-sidebar a i {
    width: 20px; /* fixes alignment */
    text-align: center;
}

.admin-sidebar a:hover {
    background: #c96800;
    cursor: pointer;
}
</style>

<div class="admin-sidebar">
    <h2>Admin Panel</h2>
    <a href="AdminDashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
    <a href="ManageUser.jsp"><i class="fas fa-users"></i> Manage Users</a>
    <a href="ManageProducts.jsp"><i class="fas fa-box"></i> Manage Products</a>
    <a href="../Account.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>
