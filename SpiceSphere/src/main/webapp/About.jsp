<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About Us | SpiceSphere</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background-color: #fffaf0;
        color: #333;
        margin: 0;
        padding: 0;
    }

    /* Sidebar */
    .sidebar {
      position: fixed;
      top: 0;
      left: 0;
      width: 80px;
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
      margin: 25px 0;
      font-size: 22px;
      color: #666;
      transition: 0.3s;
      text-decoration: none;
    }

    .sidebar a:hover {
      color: #e67e22;
      transform: scale(1.2);
    }

    /* Main content wrapper */
    .main-content {
      margin-left: 80px; /* push content right of sidebar */
    }

    .hero-section {
        background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                    url('images/spices-bg.jpg') center/cover no-repeat;
        color: white;
        text-align: center;
        padding: 100px 20px;
    }

    .hero-section h1 {
        font-weight: 700;
        font-size: 3rem;
        color: #ffc107;
    }

    .hero-section p {
        font-size: 1.2rem;
        color: #f8f9fa;
    }

    .about-section {
        padding: 60px 20px;
    }

    .about-section h2 {
        color: #c0392b;
        font-weight: 700;
        margin-bottom: 20px;
    }

    .about-section p {
        line-height: 1.8;
        font-size: 1.1rem;
    }

    .icon-box {
        text-align: center;
        padding: 30px 20px;
        border-radius: 12px;
        transition: 0.3s;
        background-color: white;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    .icon-box i {
        font-size: 2.5rem;
        color: #e67e22;
        margin-bottom: 15px;
    }

    .icon-box:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }

    footer {
        background-color: #c0392b;
        color: white;
        text-align: center;
        padding: 20px;
        margin-left: 80px; /* align footer with main content */
    }

    footer a {
        color: #ffd700;
        text-decoration: none;
    }
    footer a:hover {
        text-decoration: underline;
    }

    @media (max-width: 768px) {
      .sidebar {
        width: 60px;
      }
      .main-content, footer {
        margin-left: 60px;
      }
      .hero-section h1 {
        font-size: 2.2rem;
      }
    }
</style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
  <a href="Home.jsp" title="Home"><i class="fas fa-home"></i></a>
  <a href="ViewRecipe.jsp" title="Recipes"><i class="fas fa-utensils"></i></a>
  <a href="About.jsp" title="About"><i class="fas fa-info-circle"></i></a>
  <a href="Account.jsp" title="Account"><i class="fas fa-sign-in-alt"></i></a>
</div>

<!-- Main Content -->
<div class="main-content">

  <!-- Hero Section -->
  <section class="hero-section">
      <h1>About SpiceSphere</h1>
      <p>Blending the world’s finest spices into unforgettable flavors.</p>
  </section>

  <!-- About Content -->
  <section class="about-section container">
      <div class="row align-items-center">
          <div class="col-md-6 mb-4">
              <img src="images/about.jpg" alt="Our Kitchen" class="img-fluid rounded shadow ">
          </div>
          <div class="col-md-6">
              <h2>Our Story</h2>
              <p>
                  Welcome to <strong>SpiceSphere</strong> – your ultimate destination for authentic, aromatic, and
                  flavorful experiences! We believe that every dish tells a story, and spices are the heart of that story.
                  From Indian masalas to exotic blends around the world, we bring you closer to culinary magic.
              </p>
              <p>
                  Founded with passion by food lovers, SpiceSphere celebrates culture, creativity, and connection — one plate at a time.
              </p>
          </div>
      </div>
  </section>

  <!-- Mission / Vision Icons -->
  <section class="container my-5">
      <div class="row g-4">
          <div class="col-md-4">
              <div class="icon-box">
                  <i class="fa-solid fa-seedling"></i>
                  <h5>Pure Ingredients</h5>
                  <p>We source the finest natural spices from trusted farmers to ensure purity and quality in every grain.</p>
              </div>
          </div>
          <div class="col-md-4">
              <div class="icon-box">
                  <i class="fa-solid fa-fire-flame-curved"></i>
                  <h5>Passionate Cooking</h5>
                  <p>Our recipes ignite your senses with vibrant colors, bold flavors, and a passion for perfection.</p>
              </div>
          </div>
          <div class="col-md-4">
              <div class="icon-box">
                  <i class="fa-solid fa-globe"></i>
                  <h5>Global Taste</h5>
                  <p>We bring together the diverse flavors of the world to your kitchen — because taste knows no borders.</p>
              </div>
          </div>
      </div>
  </section>

</div> <!-- end main-content -->

<!-- Footer -->
<%@ include file="Footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
