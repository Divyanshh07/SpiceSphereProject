<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>All Recipes | SpiceSphere</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
/* Body & Layout */
body {
    font-family: "Segoe UI", sans-serif;
    background: #fafafa;
    margin: 0;
    padding: 20px 20px 20px 100px; /* Left padding for sidebar space */
}

/* Page Title */
h1 {
    color: #e67e22;
    margin-bottom: 10px;
    text-align: center;
}

/* Search Info Text */
h3 {
    text-align: center;
    color: #555;
    font-weight: normal;
    margin-bottom: 25px;
}

/* Sidebar */
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 70px;
    height: 100%;
    background: #f9f9f9;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 20px 0;
    box-shadow: 2px 0 8px rgba(0,0,0,0.08);
    z-index: 1000;
}
.sidebar a {
    margin: 20px 0;
    font-size: 22px;
    color: #666;
    transition: 0.3s;
    text-decoration: none;
}
.sidebar a:hover { color: #e67e22; transform: scale(1.2); }

/* Category Filter Buttons */
.category-filter {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin-bottom: 30px;
    flex-wrap: wrap;
}
.category-filter button {
    padding: 10px 20px;
    border: none;
    border-radius: 20px;
    background: #e67e22;
    color: #fff;
    cursor: pointer;
    transition: 0.3s;
}
.category-filter button:hover { background: #d35400; }
.category-filter button.active { background: #c0392b; }

/* Recipes Grid */
.recipes {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 25px;
}

/* Recipe Card */
.card {
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 6px 12px rgba(0,0,0,0.08);
    overflow: hidden;
    transition: 0.3s;
    display: flex;
    flex-direction: column;
    height: 360px;
}
.card img {
    width: 100%;
    height: 150px;
    object-fit: cover;
}
.card-body {
    padding: 15px;
    text-align: center;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    flex-grow: 1;
}
.card-body h3 {
    font-size: 18px;
    margin-bottom: 10px;
    color: #e67e22;
}
.card-body p {
    font-size: 14px;
    color: #666;
    margin-bottom: 10px;
    overflow: auto;
    flex-grow: 1;
}
.card-body button {
    background: #e67e22;
    border: none;
    color: #fff;
    padding: 8px 20px;
    border-radius: 20px;
    cursor: pointer;
    transition: 0.3s;
}
.card-body button:hover { background: #d35400; }
.card:hover {
    transform: translateY(-6px);
    box-shadow: 0 12px 20px rgba(0,0,0,0.12);
}

/* Responsive */
@media (max-width: 1200px) { .recipes { grid-template-columns: repeat(3, 1fr); } }
@media (max-width: 900px)  { .recipes { grid-template-columns: repeat(2, 1fr); } }
@media (max-width: 600px)  { .recipes { grid-template-columns: 1fr; } }
</style>

<script>
function filterCategory(category) {
    let url = "ViewRecipe.jsp";
    const query = new URLSearchParams(window.location.search).get("q");
    if (query) {
        url += "?q=" + encodeURIComponent(query);
        if (category !== "All") url += "&category=" + encodeURIComponent(category);
    } else if (category !== "All") {
        url += "?category=" + encodeURIComponent(category);
    }
    window.location.href = url;
}
</script>
</head>
<body>

  <!-- Sidebar -->
  <div class="sidebar">
    <a href="Home.jsp"><i class="fas fa-home"></i></a>
    <a href="ViewRecipe.jsp"><i class="fas fa-utensils"></i></a>
    <a href="About.jsp"><i class="fas fa-info-circle"></i></a>
    <a href="Account.jsp"><i class="fas fa-sign-in-alt icon-login"></i></a>
  </div>

<h1>All Recipes</h1>

<%
    // Get parameters
    String searchQuery = request.getParameter("q");
    String selectedCategory = request.getParameter("category");
    if (selectedCategory == null) selectedCategory = "All";

    if (searchQuery != null && !searchQuery.trim().isEmpty()) {
%>
    <h3>Search results for "<%= searchQuery %>"</h3>
<%
    } else {
%>
    <h3><%= selectedCategory.equals("All") ? "Showing all recipes" : selectedCategory + " Recipes" %></h3>
<%
    }
%>

<!-- Category filter buttons -->
<div class="category-filter">
<%
    String[] categories = {"All","Indian","Western","Gujarati","Chinese"};
    for(String cat : categories){
%>
    <button onclick="filterCategory('<%= cat %>')" 
        <%= cat.equals(selectedCategory)?"class='active'":"" %>>
        <%= cat %>
    </button>
<%
    }
%>
</div>

<div class="recipes">
<%
    String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb";
    String dbUser = "root";
    String dbPass = "Mysql@07";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);

        StringBuilder sql = new StringBuilder("SELECT * FROM recipes WHERE 1=1");
        if (!"All".equals(selectedCategory)) {
            sql.append(" AND category=?");
        }
        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            sql.append(" AND (title LIKE ? OR description LIKE ?)");
        }
        sql.append(" ORDER BY id DESC");

        PreparedStatement ps = con.prepareStatement(sql.toString());

        int paramIndex = 1;
        if (!"All".equals(selectedCategory)) {
            ps.setString(paramIndex++, selectedCategory);
        }
        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            String keyword = "%" + searchQuery + "%";
            ps.setString(paramIndex++, keyword);
            ps.setString(paramIndex++, keyword);
        }

        ResultSet rs = ps.executeQuery();
        boolean found = false;
        while (rs.next()) {
            found = true;
%>
<div class="card">
  <img src="<%= rs.getString("image_url") %>" alt="<%= rs.getString("title") %>">
  <div class="card-body">
    <h3><%= rs.getString("title") %></h3>
    <p><%= rs.getString("description") %></p>
    <button onclick="window.location.href='Recipe.jsp?id=<%= rs.getInt("id") %>'">View Recipe</button>
  </div>
</div>
<%
        }
        if (!found) {
%>
    <p style="color:#999; font-size:18px; text-align:center;">No recipes found.</p>
<%
        }
        con.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error fetching recipes: " + e.getMessage() + "</p>");
    }
%>
</div>

<br><br>
<%@include file="Footer.jsp" %>

</body>
</html>
