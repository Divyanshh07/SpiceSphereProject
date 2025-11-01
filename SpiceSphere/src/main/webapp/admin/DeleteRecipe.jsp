<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Check admin session
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equalsIgnoreCase("admin")){
        response.sendRedirect("../Account.jsp?msg=Please+login+as+admin");
        return;
    }

    String id = request.getParameter("id");

    if(id != null && !id.isEmpty()){
        String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb";
        String dbUser = "root";
        String dbPass = "Mysql@07";

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            PreparedStatement ps = con.prepareStatement("DELETE FROM recipes WHERE id=?");
            ps.setString(1, id);
            int rows = ps.executeUpdate();
            con.close();

            if(rows > 0){
                // Optional: set a success message in session
                session.setAttribute("msg", "Recipe deleted successfully!");
            } else {
                session.setAttribute("msg", "Recipe not found!");
            }
        } catch(Exception e){
            session.setAttribute("msg", "Error: " + e.getMessage());
        }
    } else {
        session.setAttribute("msg", "Invalid recipe ID!");
    }

    response.sendRedirect("ManageRecipes.jsp");
%>
