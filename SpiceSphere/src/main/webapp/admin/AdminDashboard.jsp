<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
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

    int totalUsers = 0;
    int totalRecipes = 0;
    int totalViews = 0;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM users");
        if(rs.next()) totalUsers = rs.getInt(1);

        rs = st.executeQuery("SELECT COUNT(*) FROM recipes");
        if(rs.next()) totalRecipes = rs.getInt(1);

        rs = st.executeQuery("SELECT SUM(views) FROM recipes");
        if(rs.next()) totalViews = rs.getInt(1);

        con.close();
    } catch(Exception e){
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | SpiceSphere</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
.card h2 { margin-bottom:15px; }
.stats { display:flex; gap:20px; flex-wrap:wrap; }
.stat { flex:1; min-width:150px; background:#fff3e0; padding:20px; border-radius:10px; text-align:center; box-shadow:0 2px 8px rgba(0,0,0,0.1); }
.stat h3 { font-size:24px; margin-bottom:5px; color:#e17a00;}
.stat p { font-size:16px; color:#555; }

canvas#dashboardChart { max-height:220px; } /* smaller chart */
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
        <h1>Welcome, <%= adminEmail %></h1>
    </div>

    <!-- Stats Cards -->
    <div class="stats">
        <div class="stat">
            <h3><%= totalUsers %></h3>
            <p>Total Users</p>
        </div>
        <div class="stat">
            <h3><%= totalRecipes %></h3>
            <p>Total Recipes</p>
        </div>
        <div class="stat">
            <h3><%= totalViews %></h3>
            <p>Total Views</p>
        </div>
    </div>

    <!-- Line Chart -->
    <div class="card">
        <h2>Views & Recipes Trend</h2>
        <canvas id="dashboardChart"></canvas>
    </div>
</div>

<script>
const ctx = document.getElementById('dashboardChart').getContext('2d');
const dashboardChart = new Chart(ctx, {
    type: 'line',
    data: {
        labels: ['Users','Recipes','Views'],
        datasets: [{
            label: 'Counts',
            data: [<%= totalUsers %>, <%= totalRecipes %>, <%= totalViews %>],
            borderColor: '#e17a00',
            backgroundColor: 'rgba(225,122,0,0.2)',
            tension: 0.4, // zigzag effect
            fill: true,
            pointRadius: 5
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        scales: { y: { beginAtZero: true } },
        plugins: { legend: { display: false } }
    }
});
</script>

</body>
</html>
