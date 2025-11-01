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

    String message = "";

    if(request.getMethod().equalsIgnoreCase("POST")){
        String title = request.getParameter("title");
        String desc = request.getParameter("description");
        String ingredients = request.getParameter("ingredients");
        String steps = request.getParameter("steps");
        String img = request.getParameter("image_url");
        String category = request.getParameter("category");

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO recipes(title,description,ingredients,steps,image_url,category) VALUES(?,?,?,?,?,?)"
            );
            ps.setString(1, title);
            ps.setString(2, desc);
            ps.setString(3, ingredients);
            ps.setString(4, steps);
            ps.setString(5, img);
            ps.setString(6, category);

            int i = ps.executeUpdate();
            if(i>0) message="✅ Recipe added successfully!";
            con.close();
        } catch(Exception e){
            message="❌ Error: "+e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Recipe | Admin Panel</title>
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

<h1 style="text-align:center;">Add New Recipe</h1>

<% if(!message.isEmpty()){ %>
    <p class="message"><%= message %></p>
<% } %>

<form method="post">
    <label>Title:</label>
    <input type="text" name="title" required>

    <label>Description:</label>
    <textarea name="description" rows="3" required></textarea>

    <label>Ingredients:</label>
    <textarea name="ingredients" rows="3" required></textarea>

    <label>Steps:</label>
    <textarea name="steps" rows="6" required></textarea>

    <label>Image URL:</label>
    <input type="text" name="image_url" required placeholder="images/whitesaucepasta.jpg">

    <label>Category:</label>
    <select name="category" required>
        <option value="Indian">Indian</option>
        <option value="Western">Western</option>
        <option value="Gujarati">Gujarati</option>
        <option value="Chinese">Chinese</option>
        <option value="Dessert">Dessert</option>
    </select>

    <button type="submit">Add Recipe</button>
</form>

</body>
</html>
