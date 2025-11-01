<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.net.URLEncoder" %>
<%
String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb";
String dbUser = "root";
String dbPass = "Mysql@07";

String action = request.getParameter("action");
String message = "";

if("login".equals(action)){
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=? AND password=?");
        ps.setString(1, email);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            String role = rs.getString("role");
            session.setAttribute("user", email);
            session.setAttribute("role", role);

            if("admin".equalsIgnoreCase(role)){
                response.sendRedirect("admin/AdminDashboard.jsp");
            } else {
                response.sendRedirect("Home.jsp");
            }
        } else {
            message = "Invalid email or password!";
            response.sendRedirect("Account.jsp?msg=" + URLEncoder.encode(message, "UTF-8"));
        }

        con.close();
    } catch(Exception e){
        message = "Error: " + e.getMessage();
        response.sendRedirect("Account.jsp?msg=" + URLEncoder.encode(message, "UTF-8"));
    }

} else if("signup".equals(action)){
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        PreparedStatement check = con.prepareStatement("SELECT * FROM users WHERE email=?");
        check.setString(1, email);
        ResultSet rs = check.executeQuery();

        if(rs.next()){
            message = "Email already registered!";
        } else {
            PreparedStatement ps = con.prepareStatement("INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, "user"); // default role = user
            ps.executeUpdate();
            message = "Signup successful! You can login now.";
        }
        con.close();
        response.sendRedirect("Account.jsp?msg=" + URLEncoder.encode(message, "UTF-8"));
    } catch(Exception e){
        message = "Error: " + e.getMessage();
        response.sendRedirect("Account.jsp?msg=" + URLEncoder.encode(message, "UTF-8"));
    }
} else {
    response.sendRedirect("Account.jsp");
}
%>
