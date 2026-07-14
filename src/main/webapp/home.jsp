<%@page import="com.tap.model.Restaurant"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodieExpress — Delicious Food, Delivered Fast</title>
    <meta name="description" content="Order from the best local restaurants with FoodieExpress. Fast delivery, great food.">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg: #111111;
            --surface: #1A1A1A;
            --surface-elevated: #222222;
            --text-primary: #FFFFFF;
            --text-secondary: #999999;
            --text-muted: #666666;
            --accent: #E23744;
            --accent-hover: #c62f3b;
            --border: rgba(255,255,255,0.08);
            --border-hover: rgba(255,255,255,0.15);
            --success: #48c479;
        }

        *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }
        html { scroll-behavior:smooth; }
        body { background:var(--bg); color:var(--text-primary); font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif; line-height:1.6; min-height:100vh; display:flex; flex-direction:column; -webkit-font-smoothing:antialiased; }
        a { text-decoration:none; color:inherit; }

        /* ── Navbar ── */
        .navbar { position:sticky; top:0; z-index:1000; background:rgba(17,17,17,0.95); backdrop-filter:blur(12px); border-bottom:1px solid var(--border); height:70px; display:flex; align-items:center; justify-content:space-between; padding:0 40px; }
        .nav-logo { font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif; font-weight:800; font-size:1.5rem; color:var(--text-primary); }
        .nav-logo span { color:var(--accent); }
        .nav-menu { list-style:none; display:flex; gap:32px; align-items:center; }
        .nav-link { font-size:0.9rem; font-weight:500; color:var(--text-secondary); transition:color 0.2s; padding:8px 0; }
        .nav-link:hover { color:var(--text-primary); }
        .nav-link.active { color:var(--accent); position:relative; }
        .nav-link.active::after { content:''; position:absolute; bottom:-1px; left:0; right:0; height:2px; background:var(--accent); border-radius:1px; }

        /* ── Hero ── */
        .hero {
            position: relative;
            min-height: 85vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .hero-bg {
            position: absolute; inset: 0; z-index: 0;
            background: url('images/food_bg.jpg') center/cover no-repeat;
            filter: brightness(0.85);
        }
        .hero-overlay {
            position: absolute; inset: 0; z-index: 1;
            background: linear-gradient(135deg, rgba(17,17,17,0.2) 0%, rgba(17,17,17,0.5) 100%);
        }
        .hero-content {
            position: relative; z-index: 2;
            display: flex; align-items: center; justify-content: center; text-align: center;
            max-width: 1000px; width: 100%; padding: 40px;
        }
        .hero-text { flex: 1; max-width: 800px; margin: 0 auto; }
        .hero-headline {
            font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif;
            font-weight: 800; font-size: 3.8rem; color: #FFFFFF; line-height: 1.08;
            margin-bottom: 20px;
        }
        .hero-headline .accent { color: var(--accent); }
        .hero-sub {
            font-size: 1.15rem; color: rgba(255,255,255,0.75); margin-bottom: 36px; line-height: 1.7;
        }
        .hero-cta {
            display: inline-block; background: #E23744; color: #FFFFFF;
            padding: 18px 52px; border-radius: 14px; font-weight: 700; font-size: 1.05rem;
            transition: all 0.25s; letter-spacing: 0.02em;
        }
        .hero-cta:hover {
            transform: translateY(-3px); box-shadow: 0 8px 30px rgba(226,55,68,0.4); background: #c62f3b;
        }

        /* ── Section Header ── */
        .section-header { padding: 60px 40px 32px; }
        .section-header h2 {
            font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif;
            font-weight: 800; font-size: 2rem; color: var(--text-primary);
        }

        /* ── Grid ── */
        .grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(300px,1fr)); gap:28px; padding:0 40px 80px; }

        /* ── Card ── */
        .card {
            background: var(--surface); border: 1px solid var(--border); border-radius: 16px;
            overflow: hidden; transition: transform 0.25s ease, border-color 0.25s ease, box-shadow 0.25s ease;
            cursor: pointer;
        }
        .card:hover { transform: translateY(-4px); border-color: var(--border-hover); box-shadow: 0 12px 40px rgba(0,0,0,0.3); }
        .card img { width:100%; height:200px; object-fit:cover; display:block; }
        .card-body { padding: 20px; }
        .card-title { font-size: 1.1rem; font-weight: 600; color: var(--text-primary); margin-bottom: 6px; }
        .card-meta { font-size: 0.8rem; color: var(--text-muted); text-transform: uppercase; letter-spacing: 0.04em; font-weight: 600; margin-bottom: 12px; }
        .card-info { display:flex; gap:16px; font-size:0.85rem; color:var(--text-secondary); align-items:center; }
        .card-info span { display:flex; align-items:center; gap:4px; }
        .badge { font-size:0.7rem; font-weight:700; padding:4px 10px; border-radius:6px; text-transform:uppercase; letter-spacing:0.04em; }
        .badge-open { background:rgba(72,196,121,0.12); color:#48c479; }
        .badge-closed { background:rgba(226,55,68,0.12); color:#E23744; }

        .empty-state { text-align:center; padding:60px 20px; color:var(--text-muted); font-size:1.1rem; grid-column:1/-1; }

        /* ── Rich Footer ── */
        .footer {
            margin-top: auto; border-top: 1px solid var(--border);
            background: rgba(17,17,17,0.5); padding: 60px 40px 24px;
            color: var(--text-muted); font-size: 0.9rem;
        }
        .footer-content { max-width:1200px; margin:0 auto; display:flex; flex-wrap:wrap; gap:40px; justify-content:space-between; margin-bottom:40px; }
        .footer-brand { flex:1; min-width:250px; max-width:400px; }
        .footer-brand p { line-height: 1.6; }
        .footer-links { display:flex; gap:60px; flex-wrap:wrap; }
        .footer-col { display:flex; flex-direction:column; gap:12px; }
        .footer-col h4 { color:var(--text-primary); font-weight:600; font-size:1rem; margin-bottom:8px; }
        .footer-col a { transition:color 0.2s; }
        .footer-col a:hover { color:var(--accent); }
        .footer-bottom { max-width:1200px; margin:0 auto; padding-top:24px; border-top:1px solid var(--border); text-align:center; font-size:0.85rem; }

        @media (max-width: 900px) {
            .hero-content { flex-direction: column; text-align: center; gap: 40px; }
            .hero-headline { font-size: 2.8rem; }
            .hero-plate { width: 260px; height: 260px; }
            .footer-content { flex-direction:column; gap:32px; }
        }
        @media (max-width: 480px) {
            .hero-headline { font-size: 2.2rem; }
            .hero-plate { width: 200px; height: 200px; }
            .grid { grid-template-columns: 1fr; padding: 0 16px 60px; }
            .navbar { padding: 0 16px; }
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar">
        <a href="home" class="nav-logo">Foodie<span>Express</span></a>
        <ul class="nav-menu">
            <li><a href="home" class="nav-link active">Home</a></li>
            <li><a href="RestaurantServlet" class="nav-link">Restaurants</a></li>
            <li><a href="Cart.jsp" class="nav-link">Cart</a></li>
            <li><a href="OrderHistoryServlet" class="nav-link">My Orders</a></li>
            <li><a href="Profile.jsp" class="nav-link">Profile</a></li>
            <%
                com.tap.model.Customer _navCustomer = (com.tap.model.Customer) session.getAttribute("customer");
                if (_navCustomer != null) {
            %>
                <li><a href="Logout.jsp" class="nav-link">Logout</a></li>
            <% } else { %>
                <li><a href="Login.html" class="nav-link" style="background:var(--accent);color:#fff;padding:8px 20px;border-radius:8px;font-weight:600;">Login</a></li>
            <% } %>
        </ul>
    </nav>

    <!-- Hero with Plate Animation -->
    <section class="hero">
        <div class="hero-bg"></div>
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <div class="hero-text">
                <h1 class="hero-headline">Delicious Food,<br><span class="accent">Delivered Fast.</span></h1>
                <p class="hero-sub">Order from the best local restaurants with lightning-fast delivery right to your doorstep. Fresh, hot, and always on time.</p>
                <a href="RestaurantServlet" class="hero-cta">Explore Restaurants &#8594;</a>
            </div>

        </div>
    </section>

    <!-- Top Restaurants -->
    <div class="section-header">
        <h2>Top Restaurants</h2>
    </div>

    <div class="grid">
        <% if (allRestaurants != null && !allRestaurants.isEmpty()) {
               for (Restaurant r : allRestaurants) { %>
            <a href="MenuServlet?restaurantId=<%= r.getRestaurantId() %>" class="card">
                <img src="<%= r.getImagepath() %>"
                     alt="<%= r.getName() %>"
                     onerror="this.style.background='linear-gradient(135deg,#1A1A1A,#222)';this.style.height='200px';this.alt='No Image'">
                <div class="card-body">
                    <div class="card-title"><%= r.getName() %></div>
                    <div class="card-meta"><%= r.getCulsinetype() %></div>
                    <div class="card-info">
                        <span>&#9733; <%= r.getRating() %></span>
                        <span><%= r.getDeliveryTime() %> min</span>
                        <% if (r.isActive()) { %>
                            <span class="badge badge-open">Open</span>
                        <% } else { %>
                            <span class="badge badge-closed">Closed</span>
                        <% } %>
                    </div>
                </div>
            </a>
        <%     }
           } else { %>
            <div class="empty-state">No restaurants available at the moment.</div>
        <% } %>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <div class="footer-brand">
                <div class="nav-logo" style="margin-bottom: 16px;">Foodie<span style="color:var(--accent);">Express</span></div>
                <p>Delivering your favorite meals, right to your doorstep. Fresh, fast, and reliable.</p>
            </div>
            <div class="footer-links">
                <div class="footer-col">
                    <h4>Company</h4>
                    <a href="#">About Us</a>
                    <a href="#">Careers</a>
                    <a href="#">Blog</a>
                </div>
                <div class="footer-col">
                    <h4>Legal</h4>
                    <a href="#">Terms & Conditions</a>
                    <a href="#">Privacy Policy</a>
                    <a href="#">Cookie Policy</a>
                </div>
                <div class="footer-col">
                    <h4>Contact</h4>
                    <a href="#">Help & Support</a>
                    <a href="#">Partner with us</a>
                    <a href="#">Ride with us</a>
                </div>
            </div>
        </div>
        <div class="footer-bottom">
            &copy; 2026 FoodieExpress. All rights reserved.
        </div>
    </footer>

</body>
</html>
