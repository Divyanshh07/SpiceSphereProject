<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Services - SmartBank</title>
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

        /* Services Section */
        .services {
            padding: 60px 20px;
        }
        .services h2 {
            text-align: center;
            font-size: 32px;
            margin-bottom: 40px;
            color: #0a3d62;
        }
        .service-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            justify-content: center;
        }
        .service-card {
            flex: 1 1 300px;
            background-color: #f9f9f9;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        .service-card:hover {
            transform: translateY(-5px);
        }
        .service-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .service-card h3 {
            color: #0a3d62;
            margin: 15px;
        }
        .service-card p {
            color: #555;
            font-size: 15px;
            line-height: 1.6;
            padding: 0 15px 20px;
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
            .service-grid {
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
    <h1>Our Banking Services</h1>
    <p>Explore a wide range of secure and smart digital banking solutions designed to make your financial life easier.</p>
</section>


    <!-- Services Section -->
    <section class="services container">
        <h2>What We Offer</h2>
        <div class="service-grid">

            <div class="service-card">
                <img src="https://images.pexels.com/photos/4841737/pexels-photo-4841737.jpeg" alt="Digital Banking">
                <h3>Digital Banking</h3>
                <p>Access your account, transfer funds, and manage transactions securely from any device, anywhere, anytime.</p>
            </div>

            <div class="service-card">
                <img src="https://images.pexels.com/photos/7821552/pexels-photo-7821552.jpeg" alt="Secure Payments">
                <h3>Secure Payments</h3>
                <p>Make fast and encrypted payments using our SmartPay system with instant confirmation and fraud protection.</p>
            </div>

            <div class="service-card">
                <img src="https://images.pexels.com/photos/8292888/pexels-photo-8292888.jpeg" alt="Loans & Credit">
                <h3>Loans & Credit</h3>
                <p>Apply for personal, business, or education loans with quick approvals and flexible repayment options.</p>
            </div>

            <div class="service-card">
                <img src="https://images.pexels.com/photos/9783346/pexels-photo-9783346.jpeg" alt="AI Assistance">
                <h3>AI Banking Assistant</h3>
                <p>Get instant help with our AI-powered assistant — track expenses, get insights, and manage your account smarter.</p>
            </div>

            <div class="service-card">
                <img src="https://images.pexels.com/photos/6266267/pexels-photo-6266267.jpeg" alt="Customer Support">
                <h3>24/7 Support</h3>
                <p>Our expert team is available around the clock to assist you with queries, transactions, and technical help.</p>
            </div>

        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta">
        <h2>Start Your SmartBank Journey Today</h2>
        <p>Join thousands of customers who trust SmartBank for secure and smart digital banking.</p>
        <a href="Register.jsp">Open an Account</a>
    </section>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 SmartBank. All rights reserved.</p>
    </footer>
</body>
</html>
