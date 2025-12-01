<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Homepage.aspx.cs" Inherits="Proj1.Homepage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <title>Tick & Trend</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #e6f2fa;
            color: #222;
        }

        /* Navbar */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 60px;
            background: #111;
            position: relative;
            z-index: 10;
        }

        header h1 {
            color: #fff;
            font-size: 26px;
            letter-spacing: 1px;
        }

        header h1 span {
            color: #e63946;
        }

        nav a {
            color: #fff;
            margin-left: 35px;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }

        nav a:hover {
            color: #e63946;
        }

        /* Hero Section with Full Background Image */
        .hero {
            background: url('images/hero-bg.jpg') no-repeat center center/cover;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 0 8%;
            position: relative;
            color: #000000;
        }

        .hero::after {
            content: '';
            position: absolute;
            top: 0; left: 0;
            width: 100%;
            height: 100%;
            background: #ECFFFF; /* dark overlay for text readability */
            z-index: 1;
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 800px;
        }

        .hero-content h2 {
            font-size: 64px;
            line-height: 1.1;
            margin-bottom: 20px;
        }

        .hero-content p {
            font-size: 22px;
            margin-bottom: 35px;
            color: #FF0000;
        }

        .hero-content a {
            display: inline-block;
            padding: 14px 30px;
            background: #e63946;
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            transition: background 0.3s;
        }

        .hero-content a:hover {
            background: #c72f3a;
        }

        /* Featured Section */
        .featured {
            padding: 60px 8%;
            background: #f9fbfd;
            text-align: center;
        }

        .featured h3 {
            font-size: 34px;
            margin-bottom: 20px;
        }

        .featured p {
            max-width: 700px;
            margin: 0 auto 40px;
            font-size: 18px;
            color: #555;
        }

        .watch-grid {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
        }

        .watch-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 220px;
            padding: 20px;
            text-align: center;
        }

        .watch-card img {
            max-width: 100%;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .watch-card h4 {
            margin-bottom: 8px;
            font-size: 18px;
        }

        .watch-card span {
            color: #e63946;
            font-weight: 600;
        }

        footer {
            background: #111;
            color: #fff;
            text-align: center;
            padding: 20px 0;
            margin-top: 40px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navbar -->
        <header>
            <h1>TICK <span>&</span> TREND</h1>
            <nav>
                <a href="Userreg.aspx">Register</a>
                <a href="Login.aspx">Login</a>
            </nav>
        </header>

        <!-- Hero Section -->
        <section class="hero">
            <div class="hero-content">
                <h2>Timeless Style,<br />Perfect Precision</h2>
                <p>Discover watches that keep you ahead of time and fashion.</p>
                <a href="userhome.aspx">Shop Now</a>
            </div>
        </section>

        <!-- Featured Watches -->
        <section class="featured">
            <h3>Featured Collections</h3>
            <p>From classic leather straps to modern smart designs, explore our best-selling watches carefully curated for every occasion.</p>
            <div class="watch-grid">
                <div class="watch-card">
                    <img src="images/watch1.jpg" alt="Watch 1">
                    <h4>Classic Silver</h4>
                    <span>$199</span>
                </div>
                <div class="watch-card">
                    <img src="images/watch2.jpg" alt="Watch 2">
                    <h4>Urban Black</h4>
                    <span>$249</span>
                </div>
                <div class="watch-card">
                    <img src="images/watch3.jpg" alt="Watch 3">
                    <h4>Elegant Gold</h4>
                    <span>$299</span>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer>
            &copy; <%: DateTime.Now.Year %> Tick & Trend. All rights reserved.
        </footer>
    </form>
</body>
</html>