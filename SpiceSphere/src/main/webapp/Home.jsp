<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SpiceSphere</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Segoe UI", sans-serif; }
    body { background: #fafafa; }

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

    /* Main content */
    .main-content { margin-left: 70px; padding: 20px; }

    /* Header */
    header {
      position: fixed;
      top: 0;
      left: 70px;
      right: 0;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 30px;
      background: #fff3e0;
      border-bottom: 1px solid #eee;
      z-index: 999;
    }
    header h1 { font-size: 22px; color: #e67e22; }

    /* Search box */
    .search-box {
      display: flex;
      background: #fff;
      border-radius: 25px;
      overflow: hidden;
      border: 1px solid #ddd;
    }
    .search-box input {
      border: none;
      padding: 10px 15px;
      outline: none;
      width: 200px;
    }
    .search-box button {
      background: #e67e22;
      border: none;
      color: #fff;
      padding: 0 15px;
      cursor: pointer;
    }
    .search-box button:hover { background: #d35400; }

    .spacer { height: 80px; }

    /* Hero Slider */
    .hero-slider { position: relative; width: 100%; height: 400px; overflow: hidden; border-radius: 12px; margin-bottom: 40px; }
    .slides { display: flex; width: 500%; height: 100%; animation: slide 25s infinite; }
    .slides img { width: 100%; height: 100%; object-fit: cover; }
    @keyframes slide {
      0%,20% {margin-left: 0;}
      25%,40% {margin-left: -100%;}
      45%,60% {margin-left: -200%;}
      65%,80% {margin-left: -300%;}
      85%,100% {margin-left: -400%;}
    }

    .overlay {
      position: absolute;
      top: 0; left: 0;
      width: 100%; height: 100%;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      text-align: center;
      background: rgba(0,0,0,0.4);
      color: #fff;
      padding: 20px;
      animation: fadeText 25s infinite;
    }
    .overlay h2 { font-size: 36px; margin-bottom: 10px; }
    .overlay p { font-size: 18px; margin-bottom: 20px; }
    .overlay button {
      background: #e67e22; border: none; color: #fff;
      padding: 12px 25px; border-radius: 25px; font-size: 16px;
      cursor: pointer; transition: 0.3s;
    }
    .overlay button:hover { background: #d35400; }

    @keyframes fadeText {
      0%,20% {opacity: 1;}
      21%,24% {opacity: 0;}
      25%,40% {opacity: 1;}
      41%,44% {opacity: 0;}
      45%,60% {opacity: 1;}
      61%,64% {opacity: 0;}
      65%,80% {opacity: 1;}
      81%,84% {opacity: 0;}
      85%,100% {opacity: 1;}
    }

    /* Recipes Section */
    .recipes-section { margin-bottom: 40px; }
    .recipes-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
    .recipes-header h2 { font-size: 26px; color: #e67e22; margin-bottom: 5px; }
    .recipes-header p { font-size: 14px; color: #666; }
    .view-all {
      background: #e67e22; color: #fff; padding: 8px 18px;
      border-radius: 20px; font-size: 14px; text-decoration: none; transition: 0.3s;
    }
    .view-all:hover { background: #d35400; }

    .recipes {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 25px;
    }
    @media (max-width:1200px) { .recipes { grid-template-columns: repeat(3, 1fr); } }
    @media (max-width:900px)  { .recipes { grid-template-columns: repeat(2, 1fr); } }
    @media (max-width:600px)  { .recipes { grid-template-columns: 1fr; } }

    .card {
      background: #fff;
      border-radius: 15px;
      box-shadow: 0 6px 12px rgba(0,0,0,0.08);
      overflow: hidden;
      transition: 0.3s;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }
    .card img { width: 100%; height: 180px; object-fit: cover; }
    .card-body { padding: 15px; text-align: center; }
    .card-body h3 { font-size: 20px; margin-bottom: 10px; color: #e67e22; }
    .card-body p { font-size: 14px; color: #666; margin-bottom: 15px; }
    .card-body button {
      background: #e67e22; border: none; color: #fff;
      padding: 8px 20px; border-radius: 20px; font-size: 14px;
      cursor: pointer; transition: 0.3s;
    }
    .card-body button:hover { background: #d35400; }
    .card:hover { transform: translateY(-6px); box-shadow: 0 12px 20px rgba(0,0,0,0.12); }
    
    /* Why Choose Section */
.why-section {
  padding: 60px 20px;
  text-align: center;
}
.why-section h2 {
  color: #c0392b;
  margin-bottom: 40px;
}
.why-box {
  background: #fff;
  border-radius: 15px;
  padding: 30px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.1);
  transition: 0.3s;
}
.why-box i {
  font-size: 2.5rem;
  color: #e67e22;
  margin-bottom: 10px;
}
.why-box:hover {
  transform: translateY(-5px);
}

  </style>
</head>
<body>

  <!-- Sidebar -->
  <div class="sidebar">
    <a href="Home.jsp"><i class="fas fa-home"></i></a>
    <a href="ViewRecipe.jsp"><i class="fas fa-utensils"></i></a>
    <a href="About.jsp"><i class="fas fa-info-circle"></i></a>
    <a href="Account.jsp"><i class="fas fa-sign-in-alt icon-login"></i></a>
  </div>

  <!-- Main content -->
  <div class="main-content">
    <header>
      <h1>SpiceSphere</h1>

      <!-- ✅ Updated Search Form -->
      <form class="search-box" action="ViewRecipe.jsp" method="get">
        <input type="text" name="q" placeholder="Search recipes..." required>
        <button type="submit"><i class="fas fa-search"></i></button>
      </form>
    </header>

    <div class="spacer"></div>

    <!-- Hero Slider -->
    <section class="hero-slider">
      <div class="slides">
        <img src="https://images.pexels.com/photos/4252150/pexels-photo-4252150.jpeg" alt="Slide 1">
        <img src="https://images.pexels.com/photos/7964666/pexels-photo-7964666.jpeg" alt="Slide 2">
        <img src="https://images.pexels.com/photos/5463851/pexels-photo-5463851.jpeg" alt="Slide 3">
        <img src="https://images.pexels.com/photos/8804990/pexels-photo-8804990.jpeg" alt="Slide 4">
        <img src="https://images.pexels.com/photos/8307790/pexels-photo-8307790.jpeg" alt="Slide 5">
      </div>
      <div class="overlay">
        <h2>Discover Delicious Recipes</h2>
        <p>Your daily dose of flavors, spices, and kitchen inspiration.</p>
        <button onclick="window.location.href='ViewRecipe.jsp'">Explore Recipes</button>
      </div>
    </section>

    <!-- Recipes Section -->
    <section class="recipes-section">
      <div class="recipes-header">
        <div class="recipes-text">
          <h2>Featured Recipes</h2>
          <p>Explore a variety of dishes curated to satisfy every taste bud.</p>
        </div>
        <a href="ViewRecipe.jsp" class="view-all">View All</a>
      </div>

      <div class="recipes">
        <%
          String dbUrl = "jdbc:mysql://localhost:3306/spicespheredb";
          String dbUser = "root";
          String dbPass = "Mysql@07";

          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
              Statement st = con.createStatement();
              ResultSet rs = st.executeQuery("SELECT * FROM recipes ORDER BY id DESC LIMIT 8");

              while(rs.next()){
                  String title = rs.getString("title");
                  String description = rs.getString("description");
                  String image = rs.getString("image_url");
        %>
        <div class="card">
          <img src="<%= image %>" alt="<%= title %>">
          <div class="card-body">
            <h3><%= title %></h3>
            <p><%= description %></p>
            <button onclick="window.location.href='Recipe.jsp?id=<%= rs.getInt("id") %>'">View Recipe</button>
          </div>
        </div>
        <%
              }
              con.close();
          } catch(Exception e){
              out.println("<p style='color:red;'>Error fetching recipes: "+e.getMessage()+"</p>");
          }
        %>
      </div>
    </section>
    
     <!-- Why Choose Us -->
  <section class="why-section container">
    <h2>Why Choose SpiceSphere?</h2>
    <div class="row g-4">
      <div class="col-md-4"><div class="why-box"><i class="fa-solid fa-seedling"></i><h5>Natural Ingredients</h5><p>Fresh and pure ingredients with no compromise on taste.</p></div></div>
      <div class="col-md-4"><div class="why-box"><i class="fa-solid fa-fire-flame-curved"></i><h5>Authentic Recipes</h5><p>Inspired by cultures, perfected by chefs.</p></div></div>
      <div class="col-md-4"><div class="why-box"><i class="fa-solid fa-heart"></i><h5>Made with Love</h5><p>Every dish is crafted to bring joy to your table.</p></div></div>
    </div>
  </section>

    <%@include file="Footer.jsp" %>
  </div>
</body>
</html>
