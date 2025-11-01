<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Check admin session
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equalsIgnoreCase("admin")){
        response.sendRedirect("../Account.jsp?msg=Please+login+as+admin");
        return;
    }
    String adminEmail = (String) session.getAttribute("user");

    // DB Connection
    String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb";
    String dbUser = "root";
    String dbPass = "Mysql@07";

    String message = "";

    // Add new user if form submitted
    if(request.getMethod().equalsIgnoreCase("POST")){
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);

            // Check if email exists
            PreparedStatement check = con.prepareStatement("SELECT * FROM users WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();
            if(rs.next()){
                message = "Email already exists!";
            } else {
                PreparedStatement ps = con.prepareStatement("INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, "user");
                ps.executeUpdate();
                message = "User added successfully!";
            }
            con.close();
        }catch(Exception e){
            message = "Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Users | Admin Panel</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body { margin:0; font-family:'Poppins',sans-serif; background:#f4f4f9;}
.sidebar { position:fixed; top:0; left:0; width:220px; height:100%; background:#e17a00; color:white; padding-top:30px; }
.sidebar h2 { text-align:center; margin-bottom:30px;}
.sidebar a { display:flex; align-items:center; gap:10px; color:white; padding:15px 20px; text-decoration:none; transition:0.3s;}
.sidebar a i { width:20px; text-align:center;}
.sidebar a:hover { background:#c96800; }
.main-content { margin-left:220px; padding:20px; }
.header { display:flex; justify-content:space-between; align-items:center; margin-bottom:20px; }
.header h1 { color:#333; }
.card { background:white; padding:20px; margin:10px 0; border-radius:10px; box-shadow:0 3px 10px rgba(0,0,0,0.1);}
input[type=text], input[type=email], input[type=password] {
    width:100%; padding:10px; margin:10px 0; border:1px solid #ccc; border-radius:5px; box-sizing:border-box;
}
button.submit-btn, button.action-btn { background:#e17a00; color:white; border:none; padding:10px 15px; border-radius:5px; cursor:pointer; transition:0.3s; }
button.submit-btn:hover, button.action-btn:hover { background:#c96800; }
.message { margin:10px 0; color:green; }
table { width:100%; border-collapse:collapse; margin-top:20px; }
table, th, td { border:1px solid #ddd; }
th, td { padding:12px; text-align:left; }
th { background:#e17a00; color:white; }
tr:nth-child(even) { background:#f9f9f9; }
form.inline { display:inline; }
</style>
</head>
<body>

<div class="sidebar">
    <h2>Admin Panel</h2>
    <a href="AdminDashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
    <a href="ManageUser.jsp"><i class="fas fa-users"></i> Manage Users</a>
    <a href="ManageRecipes.jsp"><i class="fas fa-box"></i> Manage Recipes</a>
    <a href="../Account.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>

<div class="main-content">
    <div class="header">
        <h1>Manage Users</h1>
    </div>

    <!-- Add User Form -->
    <div class="card">
        <h2>Add New User</h2>
        <% if(!message.isEmpty()) { %>
            <p class="message"><%= message %></p>
        <% } %>
        <form action="ManageUser.jsp" method="post">
            <label>Full Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit" class="submit-btn"><i class="fas fa-plus"></i> Add User</button>
        </form>
    </div>

    <!-- Registered Users Table -->
    <div class="card">
        <h2>Registered Users</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM users WHERE role='user'");

                    while(rs.next()){
                        int id = rs.getInt("id");
                        String name = rs.getString("name");
                        String email = rs.getString("email");
            %>
            <tr>
                <td><%= id %></td>
                <td><%= name %></td>
                <td><%= email %></td>
                <td>
                    <form action="EditUser.jsp" method="get" class="inline">
                        <input type="hidden" name="id" value="<%= id %>">
                        <button class="action-btn" type="submit"><i class="fas fa-edit"></i> Edit</button>
                    </form>
                    <form action="DeleteUser.jsp" method="post" class="inline" onsubmit="return confirm('Are you sure?');">
                        <input type="hidden" name="id" value="<%= id %>">
                        <button class="action-btn" type="submit"><i class="fas fa-trash"></i> Delete</button>
                    </form>
                </td>
            </tr>
            <%
                    }
                    con.close();
                } catch(Exception e) {
                    out.println("<tr><td colspan='4'>Error: "+e.getMessage()+"</td></tr>");
                }
            %>
        </table>
    </div>
</div>

</body>
</html>
