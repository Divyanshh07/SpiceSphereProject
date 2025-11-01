<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Modern Footer for SpiceSphere -->
<footer class="footer">
  <div class="footer-container">

    <!-- About Section -->
    <div class="footer-block">
      <h3>SpiceSphere</h3>
      <p>Your daily dose of flavors and kitchen inspiration. Explore Indian, Western, Chinese, and more recipes!</p>
    </div>

    <!-- Quick Links -->
    <div class="footer-block">
      <h4>Quick Links</h4>
      <ul>
        <li><a href="Home.jsp"><i class="fas fa-home"></i> Home</a></li>
        <li><a href="ViewRecipe.jsp"><i class="fas fa-utensils"></i> Recipes</a></li>
        <li><a href="About.jsp"><i class="fas fa-info-circle"></i> About</a></li>
        <li><a href="Account.jsp"><i class="fas fa-user"></i> Account</a></li>
      </ul>
    </div>

    <!-- Contact / Social -->
    <div class="footer-block">
      <h4>Connect With Us</h4>
      <p>Email: contact@spicesphere.com</p>
      <p>Phone: +91 9876543210</p>
      <div class="social-icons">
        <a href="#"><i class="fab fa-facebook-f"></i> Facebook</a>
        <a href="#"><i class="fab fa-instagram"></i> Instagram</a>
        <a href="#"><i class="fab fa-twitter"></i> Twitter</a>
      </div>
    </div>

  </div>

  <div class="footer-bottom">
    <p>&copy; 2025 SpiceSphere. All Rights Reserved.</p>
  </div>
</footer>

<style>
/* Footer Base */
.footer {
    background: #1c1c1c;
    color: #fff;
    font-family: "Segoe UI", sans-serif;
    padding: 50px 20px 20px;
}
.footer-container {
    display: flex;
    flex-wrap: wrap;
    gap: 40px;
    max-width: 1200px;
    margin: auto;
    justify-content: space-between;
}
.footer-block {
    flex: 1 1 250px;
}
.footer-block h3, .footer-block h4 {
    color: #e67e22;
    margin-bottom: 15px;
}
.footer-block p, .footer-block ul li {
    color: #ccc;
    font-size: 14px;
    line-height: 1.6;
}
.footer-block ul {
    list-style: none;
    padding: 0;
}
.footer-block ul li {
    margin-bottom: 10px;
}
.footer-block ul li a {
    text-decoration: none;
    color: #ccc;
    transition: 0.3s;
}
.footer-block ul li a:hover {
    color: #e67e22;
}

/* Social Icons */
.social-icons {
    display: flex;
    flex-direction: column;
    gap: 10px;
}
.social-icons a {
    text-decoration: none;
    color: #ccc;
    font-size: 14px;
    display: flex;
    align-items: center;
    gap: 8px;
}
.social-icons a i {
    font-size: 18px;
    width: 22px;
    text-align: center;
}
.social-icons a:hover { color: #e67e22; }

/* Footer Bottom */
.footer-bottom {
    text-align: center;
    border-top: 1px solid #333;
    padding-top: 20px;
    margin-top: 30px;
    color: #888;
    font-size: 14px;
}

/* Responsive */
@media (max-width: 900px) {
    .footer-container {
        flex-direction: column;
        align-items: center;
        text-align: center;
    }
    .social-icons {
        flex-direction: row;
        justify-content: center;
        gap: 20px;
    }
}
</style>
