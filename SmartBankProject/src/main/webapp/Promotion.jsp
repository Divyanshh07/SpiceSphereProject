<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Promotions - SmartBank</title>
    <style>
        /* Hero Section */
        .hero {
            background-color: #0a3d62;
            color: #fff;
            text-align: center;
            padding: 80px 20px;
        }
        .hero h1 {
            font-size: 42px;
            margin-bottom: 15px;
        }
        .hero p {
            font-size: 18px;
            max-width: 700px;
            margin: 0 auto;
            color: #dcdcdc;
        }

        /* Offers Section */
        .offers {
            padding: 60px 20px;
        }
        .offers h2 {
            text-align: center;
            font-size: 32px;
            margin-bottom: 40px;
            color: #0a3d62;
        }
        .offer-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            justify-content: center;
        }
        .offer-card {
            flex: 1 1 300px;
            background-color: #f9f9f9;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .offer-card:hover {
            transform: translateY(-5px);
        }
        .offer-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .offer-card h3 {
            color: #0a3d62;
            margin: 15px;
        }
        .offer-card p {
            color: #555;
            font-size: 15px;
            line-height: 1.6;
            padding: 0 15px 20px;
        }

        /* Rewards Section */
        .rewards {
            background-color: #f0f4f8;
            padding: 60px 20px;
        }
        .rewards h2 {
            text-align: center;
            font-size: 32px;
            color: #0a3d62;
            margin-bottom: 40px;
        }
        .reward-content {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: center;
            gap: 40px;
            max-width: 1000px;
            margin: 0 auto;
        }
        .reward-content img {
            width: 100%;
            max-width: 400px;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        .reward-text {
            flex: 1 1 400px;
        }
        .reward-text h3 {
            color: #0a3d62;
            margin-bottom: 15px;
        }
        .reward-text p {
            color: #555;
            line-height: 1.6;
        }

        /* CTA Section */
        .cta {
            background-color: #0a3d62;
            color: #fff;
            text-align: center;
            padding: 60px 20px;
            margin-top: 60px;
        }
        .cta h2 {
            font-size: 32px;
            margin-bottom: 15px;
        }
        .cta p {
            font-size: 18px;
            margin-bottom: 25px;
        }
        .cta a {
            background-color: #fff;
            color: #0a3d62;
            text-decoration: none;
            padding: 10px 25px;
            border-radius: 6px;
            font-weight: bold;
            transition: 0.3s;
        }
        .cta a:hover {
            background-color: #e0e0e0;
        }

        /* Footer */
        footer {
            background-color: #0a3d62;
            color: #fff;
            text-align: center;
            padding: 20px 0;
            margin-top: 50px;
        }

        @media(max-width:768px){
            .offer-grid, .reward-content {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>
</head>
<body>
<%@ include file="Navbar.jsp" %>

<!-- Hero Section -->
<section class="hero">
    <h1>Exclusive Promotions</h1>
    <p>Unlock rewards, cashback, and exciting offers exclusively for SmartBank customers.</p>
</section>

<!-- Offers Section -->
<section class="offers container">
    <h2>Current Offers</h2>
    <div class="offer-grid">
        <div class="offer-card">
            <img src="https://images.pexels.com/photos/7708809/pexels-photo-7708809.jpeg" alt="Cashback Offer">
            <h3>5% Cashback on Online Payments</h3>
            <p>Earn 5% cashback when you pay bills or shop online using your SmartBank Debit Card.</p>
        </div>

        <div class="offer-card">
            <img src="https://images.pexels.com/photos/8292888/pexels-photo-8292888.jpeg" alt="Loan Offer">
            <h3>Low-Interest Personal Loans</h3>
            <p>Apply for instant personal loans at just 8.5% interest with no hidden charges.</p>
        </div>

        <div class="offer-card">
            <img src="https://images.pexels.com/photos/3831185/pexels-photo-3831185.jpeg" alt="Credit Card Rewards">
            <h3>Credit Card Rewards Program</h3>
            <p>Earn reward points on every swipe and redeem them for exciting vouchers and gifts.</p>
        </div>
    </div>
</section>

<!-- Rewards Section -->
<section class="rewards container">
    <h2>SmartBank Rewards Club</h2>
    <div class="reward-content">
        <img src="https://images.pexels.com/photos/6694543/pexels-photo-6694543.jpeg" alt="Rewards Club">
        <div class="reward-text">
            <h3>Join Our Rewards Club</h3>
            <p>Earn points every time you transact with SmartBank. Redeem points for travel, shopping, or exclusive offers from our partner brands.  
            <br><br>
            Enjoy loyalty bonuses and special discounts as a valued customer of SmartBank.</p>
        </div>
    </div>
</section>

<!-- CTA Section -->
<section class="cta">
    <h2>Don’t Miss Out on the Latest Offers</h2>
    <p>Join SmartBank today and enjoy exciting promotions and benefits tailored for you.</p>
    <a href="Register.jsp">Open an Account</a>
</section>

<!-- Footer -->
<footer>
    <p>&copy; 2025 SmartBank. All rights reserved.</p>
</footer>

</body>
</html>
