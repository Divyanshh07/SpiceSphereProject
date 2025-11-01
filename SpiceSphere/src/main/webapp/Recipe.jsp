<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String idParam = request.getParameter("id");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Recipe Details | SpiceSphere</title>

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
body {
  font-family: "Poppins", sans-serif;
  background: #fff7f0;
  margin: 0;
  padding: 0;
}
.container {
  max-width: 900px;
  margin: 40px auto;
  background: #ffffff;
  border-radius: 12px;
  box-shadow: 0 6px 15px rgba(0, 0, 0, 0.08);
  padding: 30px;
}
h1 {
  text-align: center;
  color: #e67e22;
  margin-bottom: 15px;
  font-size: 2rem;
}
.recipe-image {
  width: 100%;
  height: 420px;
  object-fit: cover;
  border-radius: 12px;
  margin-bottom: 20px;
  border: 3px solid #f5d7b7;
}
.desc {
  text-align: justify;
  color: #444;
  font-size: 16px;
  line-height: 1.7;
  margin-bottom: 20px;
}
.section {
  margin-top: 25px;
}
.section h3 {
  color: #e67e22;
  margin-bottom: 12px;
  border-left: 5px solid #e67e22;
  padding-left: 10px;
}
.section p {
  font-size: 16px;
  line-height: 1.7;
  color: #333;
  background: #fff9f4;
  padding: 15px;
  border-radius: 10px;
  border: 1px solid #ffe2c6;
}
.back-btn {
  display: inline-block;
  margin-top: 30px;
  background: #e67e22;
  color: #fff;
  padding: 10px 20px;
  border-radius: 10px;
  text-decoration: none;
  transition: 0.3s;
}
.back-btn:hover {
  background: #d35400;
}
</style>
</head>
<body>

<div class="container">
<%
    if(idParam != null){
        int id = Integer.parseInt(idParam);
        String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb?useUnicode=true&characterEncoding=UTF-8";
        String dbUser = "root";
        String dbPass = "Mysql@07";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
            PreparedStatement ps = con.prepareStatement("SELECT * FROM recipes WHERE id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if(rs.next()){
                String title = rs.getString("title");
                String description = rs.getString("description");
                String ingredients = rs.getString("ingredients");
                String image = rs.getString("image_url");
                String steps = rs.getString("steps");
%>

    <h1><i class="fa-solid fa-utensils"></i> <%= title %></h1>
    <img src="<%= image %>" alt="<%= title %>" class="recipe-image">
    <p class="desc"><%= description %></p>

    <div class="section">
        <h3><i class="fa-solid fa-carrot"></i> Ingredients</h3>
        <p><%= ingredients.replaceAll("\n", "<br>") %></p>
    </div>

    <div class="section">
        <h3><i class="fa-solid fa-list-ol"></i> Recipe Steps</h3>
        <p><%= steps.replaceAll("\n", "<br>") %></p>
    </div>

    <a href="ViewRecipe.jsp" class="back-btn"><i class="fa-solid fa-arrow-left"></i> Back to All Recipes</a>

<%
            } else {
                out.println("<p style='color:red;text-align:center;'>Recipe not found!</p>");
            }
            con.close();
        } catch(Exception e){
            out.println("<p style='color:red;'>Error: "+e.getMessage()+"</p>");
        }
    } else {
        out.println("<p style='color:red;text-align:center;'>Invalid recipe ID!</p>");
    }
%>
</div>

</body>
</html>
