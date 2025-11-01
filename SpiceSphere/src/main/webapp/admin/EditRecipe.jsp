<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String role = (String) session.getAttribute("role");
    if(role == null || !role.equalsIgnoreCase("admin")){
        response.sendRedirect("../Account.jsp?msg=Please+login+as+admin");
        return;
    }

    String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb?useUnicode=true&characterEncoding=UTF-8";
    String dbUser = "root";
    String dbPass = "Mysql@07";
    String id = request.getParameter("id");
    String message = "";

    String title = "", desc = "", ingredients = "", steps = "", img = "", category = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        // Update data when submitted
        if(request.getMethod().equalsIgnoreCase("POST")){
            title = request.getParameter("title");
            desc = request.getParameter("description");
            ingredients = request.getParameter("ingredients");
            steps = request.getParameter("steps");
            img = request.getParameter("image_url");
            category = request.getParameter("category");

            PreparedStatement ps = con.prepareStatement(
                "UPDATE recipes SET title=?, description=?, ingredients=?, steps=?, image_url=?, category=? WHERE id=?"
            );
            ps.setString(1, title);
            ps.setString(2, desc);
            ps.setString(3, ingredients);
            ps.setString(4, steps);
            ps.setString(5, img);
            ps.setString(6, category);
            ps.setString(7, id);

            int i = ps.executeUpdate();
            if(i > 0) message = "✅ Recipe updated successfully!";
        }

        // Fetch existing recipe data
        PreparedStatement ps2 = con.prepareStatement("SELECT * FROM recipes WHERE id=?");
        ps2.setString(1, id);
        ResultSet rs = ps2.executeQuery();
        if(rs.next()){
            title = rs.getString("title");
            desc = rs.getString("description");
            ingredients = rs.getString("ingredients");
            steps = rs.getString("steps");
            img = rs.getString("image_url");
            category = rs.getString("category");
        }
        con.close();
    } catch(Exception e){
        message = "❌ Error: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Recipe | Admin Panel</title>
<style>
body { font-family:'Poppins',sans-serif; background:#f7f8fc; padding:20px;}
form { max-width:650px; margin:auto; background:#fff; padding:25px; border-radius:10px; box-shadow:0 4px 10px rgba(0,0,0,0.1);}
input, textarea, select { width:100%; padding:10px; margin:10px 0; border-radius:6px; border:1px solid #ccc; font-size:15px;}
button { background:#e17a00; color:white; border:none; padding:10px 20px; border-radius:6px; cursor:pointer;}
button:hover { background:#c96800;}
.message { text-align:center; font-weight:bold; color:green; }
label { font-weight:bold; display:block; margin-top:10px; }
</style>
</head>
<body>

<h1 style="text-align:center;">Edit Recipe</h1>

<% if(!message.isEmpty()){ %>
    <p class="message"><%= message %></p>
<% } %>

<form method="post">
    <label>Title:</label>
    <input type="text" name="title" value="<%= title %>" required>

    <label>Description:</label>
    <textarea name="description" rows="3" required><%= desc %></textarea>

    <label>Ingredients:</label>
    <textarea name="ingredients" rows="3" required><%= ingredients %></textarea>

    <label>Steps:</label>
    <textarea name="steps" rows="6" required><%= steps %></textarea>

    <label>Image URL:</label>
    <input type="text" name="image_url" value="<%= img %>" required>

    <label>Category:</label>
    <select name="category" required>
        <option value="Indian" <%= category.equals("Indian")?"selected":"" %>>Indian</option>
        <option value="Western" <%= category.equals("Western")?"selected":"" %>>Western</option>
        <option value="Gujarati" <%= category.equals("Gujarati")?"selected":"" %>>Gujarati</option>
        <option value="Chinese" <%= category.equals("Chinese")?"selected":"" %>>Chinese</option>
        <option value="Dessert" <%= category.equals("Dessert")?"selected":"" %>>Dessert</option>
    </select>

    <button type="submit">Update Recipe</button>
</form>

</body>
</html>
