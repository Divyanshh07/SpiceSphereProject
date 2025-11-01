<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SpiceSphere | Login & Signup</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
* {margin:0; padding:0; box-sizing:border-box; font-family:'Poppins',sans-serif;}
body {display:flex; justify-content:center; align-items:center; height:100vh; background:#fff5e1;}
.sidebar {position:fixed; top:0; left:0; width:70px; height:100%; background:#f9f9f9; display:flex; flex-direction:column; align-items:center; padding:20px 0; box-shadow:2px 0 8px rgba(0,0,0,0.08); z-index:1000;}
.sidebar a {margin:20px 0; font-size:22px; color:#666; transition:0.3s; text-decoration:none;}
.sidebar a:hover { color:#e67e22; transform:scale(1.2); }
.container {width:950px; display:flex; background:white; border-radius:15px; overflow:hidden; box-shadow:0 5px 25px rgba(0,0,0,0.15);}
.forms {flex:1; padding:50px;}
.side-image {flex:1; position:relative;}
.side-image img {width:100%; height:100%; object-fit:cover;}
.overlay {position:absolute; bottom:0; left:0; width:100%; padding:30px; background:rgba(0,0,0,0.45); color:white;}
h2 {margin-bottom:20px; font-weight:600; color:#333;}
.input-box {position:relative; margin-bottom:25px;}
.input-box input {width:100%; padding:10px 0; border:none; border-bottom:2px solid #ccc; outline:none; font-size:16px; transition:0.3s;}
.input-box label {position:absolute; top:10px; left:0; pointer-events:none; color:#aaa; transition:0.3s;}
.input-box input:focus ~ label,
.input-box input:valid ~ label {top:-15px; color:#e17a00; font-size:13px;}
.btn {width:100%; padding:12px; border:none; background:#e17a00; color:white; font-size:16px; font-weight:500; border-radius:5px; cursor:pointer; transition:0.3s;}
.btn:hover {background:#c96800;}
.signup-link {text-align:center; margin-top:15px;}
.signup-link a {color:#e17a00; text-decoration:none; font-weight:500;}
.hidden {display:none;}
.message {text-align:center; color:red; margin-bottom:15px;}
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
  <a href="Home.jsp"><i class="fas fa-home"></i></a>
  <a href="#"><i class="fas fa-utensils"></i></a>
  <a href="#"><i class="fas fa-list"></i></a>
  <a href="Account.jsp"><i class="fas fa-sign-in-alt icon-login"></i></a>
</div>

<div class="container">
  <div class="forms">
    <%-- Display message if exists --%>
    <%
      String msg = request.getParameter("msg");
      if(msg != null){
    %>
      <p class="message"><%= msg %></p>
    <% } %>

    <!-- Login Form -->
    <div class="form login">
      <h2>Welcome Back</h2>
      <form action="AccountProcess.jsp" method="post">
        <input type="hidden" name="action" value="login">
        <div class="input-box">
          <input type="text" name="email" required>
          <label>Email</label>
        </div>
        <div class="input-box">
          <input type="password" name="password" required>
          <label>Password</label>
        </div>
        <button type="submit" class="btn">Login</button>
        <p class="signup-link">Don't have an account? <a href="#" id="showSignup">Signup</a></p>
      </form>
    </div>

    <!-- Signup Form -->
    <div class="form signup hidden">
      <h2>Create Account</h2>
      <form action="AccountProcess.jsp" method="post">
        <input type="hidden" name="action" value="signup">
        <div class="input-box">
          <input type="text" name="name" required>
          <label>Full Name</label>
        </div>
        <div class="input-box">
          <input type="email" name="email" required>
          <label>Email</label>
        </div>
        <div class="input-box">
          <input type="password" name="password" required>
          <label>Password</label>
        </div>
        <button type="submit" class="btn">Signup</button>
        <p class="signup-link">Already have an account? <a href="#" id="showLogin">Login</a></p>
      </form>
    </div>
  </div>

  <div class="side-image">
    <img src="https://images.pexels.com/photos/678414/pexels-photo-678414.jpeg" alt="Spices">
    <div class="overlay">
      <h1>SpiceSphere</h1>
      <p>Explore the world of spices and flavors 🌶️</p>
    </div>
  </div>
</div>

<script>
const loginForm = document.querySelector('.login');
const signupForm = document.querySelector('.signup');
document.getElementById('showSignup').onclick = () => {
  loginForm.classList.add('hidden');
  signupForm.classList.remove('hidden');
};
document.getElementById('showLogin').onclick = () => {
  signupForm.classList.add('hidden');
  loginForm.classList.remove('hidden');
};
</script>

</body>
</html>
