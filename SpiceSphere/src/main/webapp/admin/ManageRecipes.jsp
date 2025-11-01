<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%
    // Check admin session
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equalsIgnoreCase("admin")) {
        response.sendRedirect("../Account.jsp?msg=Please+login+as+admin");
        return;
    }

    // Database connection
    String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb?useUnicode=true&characterEncoding=UTF-8";
    String dbUser = "root";
    String dbPass = "Mysql@07";

    List<Map<String, String>> recipes = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM recipes ORDER BY created_at DESC");
        while (rs.next()) {
            Map<String, String> r = new HashMap<>();
            r.put("id", rs.getString("id"));
            r.put("title", rs.getString("title"));
            r.put("description", rs.getString("description"));
            r.put("ingredients", rs.getString("ingredients") != null ? rs.getString("ingredients") : "");
            r.put("steps", rs.getString("steps"));
            r.put("img", rs.getString("image_url"));
            r.put("category", rs.getString("category"));
            recipes.add(r);
        }
        con.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Recipes | Admin Panel</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body { margin: 0; font-family: 'Poppins', sans-serif; background: #f4f4f9; }
.sidebar { position: fixed; top: 0; left: 0; width: 220px; height: 100%; background: #e17a00; color: white; padding-top: 30px; }
.sidebar h2 { text-align: center; margin-bottom: 30px; font-size: 1.6rem; }
.sidebar a { display: flex; align-items: center; gap: 10px; color: white; padding: 15px 20px; text-decoration: none; font-size: 0.95rem; transition: 0.3s; }
.sidebar a i { width: 20px; text-align: center; }
.sidebar a:hover { background: #c96800; }
.main-content { margin-left: 220px; padding: 25px 30px; }
.header { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; margin-bottom: 25px; }
.header h1 { color: #333; font-size: 1.8rem; }
.add-btn { background: #e17a00; color: white; padding: 10px 18px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; font-size: 0.95rem; display: inline-flex; align-items: center; gap: 5px; }
.add-btn:hover { background: #c96800; }
.card { background: white; padding: 20px; margin: 10px 0; border-radius: 10px; box-shadow: 0 3px 12px rgba(0, 0, 0, 0.1); }
table { width: 100%; border-collapse: collapse; margin-top: 20px; table-layout: fixed; }
table, th, td { border: 1px solid #ddd; }
th, td { padding: 12px 8px; text-align: left; vertical-align: top; word-wrap: break-word; }
th { background: #e17a00; color: white; }
tr:nth-child(even) { background: #f9f9f9; }
button.action-btn { background: #e17a00; color: white; border: none; padding: 6px 10px; border-radius: 5px; cursor: pointer; transition: 0.3s; font-size: 0.85rem; margin: 2px 0; }
button.action-btn:hover { background: #c96800; }
img { border-radius: 5px; max-width: 100px; max-height: 70px; object-fit: cover; }
.ingredients-box { max-height: 80px; overflow-y: auto; font-size: 13px; background: #fff8f0; padding: 5px; border-radius: 5px; }
@media (max-width: 768px) {
    .sidebar { width: 60px; padding-top: 20px; }
    .sidebar h2 { display: none; }
    .sidebar a { justify-content: center; padding: 12px; font-size: 0.8rem; }
    .main-content { margin-left: 60px; padding: 15px; }
    th, td { font-size: 0.8rem; padding: 8px 5px; }
    .header h1 { font-size: 1.4rem; }
    .add-btn { font-size: 0.8rem; padding: 8px 12px; }
    img { max-width: 70px; max-height: 50px; }
    .ingredients-box { font-size: 11px; max-height: 60px; }
}
</style>
</head>
<body>
<div class="sidebar">
    <h2>Admin Panel</h2>
    <a href="AdminDashboard.jsp"><i class="fas fa-tachometer-alt"></i>Dashboard</a>
    <a href="ManageUser.jsp"><i class="fas fa-users"></i>Manage Users</a>
    <a href="ManageRecipes.jsp"><i class="fas fa-box"></i>Manage Recipes</a>
    <a href="../Account.jsp"><i class="fas fa-sign-out-alt"></i>Logout</a>
</div>

<div class="main-content">
    <div class="header">
        <h1>Manage Recipes</h1>
        <a href="AddRecipes.jsp" class="add-btn"><i class="fas fa-plus"></i> Add Recipe</a>
    </div>

    <div class="card">
    <h2>All Recipes</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Category</th>
            <th>Description</th>
            <th>Image</th>
            <th>Actions</th>
        </tr>
        <%
            for (Map<String, String> r : recipes) {
        %>
        <tr>
            <td><%= r.get("id") %></td>
            <td><%= r.get("title") %></td>
            <td><%= r.get("category") %></td>
            <td><%= r.get("description") %></td>
            <td><img src="<%= r.get("img") %>" alt="img"></td>
            <td>
                <form action="EditRecipe.jsp" method="get" style="display:inline;">
                    <input type="hidden" name="id" value="<%= r.get("id") %>">
                    <button class="action-btn" type="submit"><i class="fas fa-edit"></i> Edit</button>
                </form>
                <form action="DeleteRecipe.jsp" method="post" style="display:inline;" onsubmit="return confirm('Are you sure?');">
                    <input type="hidden" name="id" value="<%= r.get("id") %>">
                    <button class="action-btn" type="submit"><i class="fas fa-trash"></i> Delete</button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
    </table>
</div>

</div>
</body>
</html>
