<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Prevent caching (important for security)
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setHeader("Expires", "0");

    // Invalidate user session
    if (session != null) {
        session.invalidate();
    }

    // Redirect to login page after logout
    response.sendRedirect("Login.jsp");
%>
