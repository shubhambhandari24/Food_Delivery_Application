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
    <title>Restaurants — FoodieExpress</title>
    <meta name="description" content="Browse all restaurants on FoodieExpress. Filter by cuisine and discover your next favorite meal.">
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
        .nav-logo { font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif; font-weight: 800; font-size:1.5rem; color:var(--text-primary); }
        .nav-logo span { color:var(--accent); }
        .nav-menu { list-style:none; display:flex; gap:32px; align-items:center; }
        .nav-link { font-size:0.9rem; font-weight:500; color:var(--text-secondary); transition:color 0.2s; padding:8px 0; }
        .nav-link:hover { color:var(--text-primary); }
        .nav-link.active { color:var(--accent); position:relative; }
        .nav-link.active::after { content:''; position:absolute; bottom:-1px; left:0; right:0; height:2px; background:var(--accent); border-radius:1px; }

        /* ── Page Header ── */
        .page-header {
            padding:100px 40px 24px;
            text-align:center;
        }
        .page-header h1 {
            font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif; font-weight: 800;
            font-size:2.4rem;
            color:var(--text-primary);
        }
        .page-header p {
            font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif;
            font-size:1rem;
            color:#999999;
            margin-top:12px;
        }

        /* ── Controls (Filter & Sort) ── */
        .controls-container {
            max-width:1200px;
            margin:0 auto 40px;
            padding:0 40px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            flex-wrap:wrap;
            gap:20px;
        }
        .filter-bar, .sort-bar {
            display:flex;
            align-items:center;
            flex-wrap:wrap;
            gap:8px;
        }
        .sort-bar span {
            color:var(--text-secondary);
            font-size:0.9rem;
            font-weight:600;
            margin-right:4px;
        }
        .filter-btn {
            display:inline-block;
            background:var(--surface);
            border:1px solid var(--border);
            border-radius:10px;
            padding:10px 22px;
            color:var(--text-secondary);
            font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif;
            font-size:0.85rem;
            font-weight:500;
            margin:4px;
            transition:all 0.2s;
            cursor:pointer;
        }
        .filter-btn:hover {
            border-color:var(--border-hover);
            color:var(--text-primary);
        }

        /* ── Grid ── */
        .grid {
            display:grid;
            grid-template-columns:repeat(auto-fill,minmax(300px,1fr));
            gap:28px;
            padding:0 40px 80px;
        }

        /* ── Card ── */
        .card {
            background:var(--surface);
            border:1px solid var(--border);
            border-radius:16px;
            overflow:hidden;
            transition:transform 0.25s ease, border-color 0.25s ease, box-shadow 0.25s ease;
            cursor:pointer;
        }
        .card:hover {
            transform:translateY(-4px);
            border-color:var(--border-hover);
            box-shadow:0 12px 40px rgba(0,0,0,0.3);
        }
        .card img {
            width:100%;
            height:200px;
            object-fit:cover;
            display:block;
        }
        .card-body { padding:20px; }
        .card-title { font-size:1.1rem; font-weight:600; color:var(--text-primary); margin-bottom:6px; }
        .card-meta { font-size:0.8rem; color:var(--text-muted); text-transform:uppercase; letter-spacing:0.04em; font-weight:600; margin-bottom:12px; }
        .card-info { display:flex; gap:16px; font-size:0.85rem; color:var(--text-secondary); }
        .card-info span { display:flex; align-items:center; gap:4px; }
        .badge { font-size:0.7rem; font-weight:700; padding:4px 10px; border-radius:6px; text-transform:uppercase; letter-spacing:0.04em; }
        .badge-open { background:rgba(72,196,121,0.12); color:#48c479; }
        .badge-closed { background:rgba(226,55,68,0.12); color:#E23744; }

        /* ── Empty State ── */
        .empty-state {
            grid-column:1 / -1;
            text-align:center;
            padding:80px 24px;
            color:var(--text-muted);
            font-size:1.1rem;
        }

                /* ── Rich Footer ── */
        .footer, .site-footer {
            margin-top: auto;
            border-top: 1px solid var(--border);
            background: rgba(17,17,17,0.5);
            padding: 60px 40px 24px;
            color: var(--text-muted);
            font-size: 0.9rem;
        }
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            flex-wrap: wrap;
            gap: 40px;
            justify-content: space-between;
            margin-bottom: 40px;
        }
        .footer-brand {
            flex: 1;
            min-width: 250px;
            max-width: 400px;
        }
        .footer-brand p {
            line-height: 1.6;
        }
        .footer-links {
            display: flex;
            gap: 60px;
            flex-wrap: wrap;
        }
        .footer-col {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }
        .footer-col h4 {
            color: var(--text-primary);
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
            font-weight: 600;
            font-size: 1rem;
            margin-bottom: 8px;
        }
        .footer-col a {
            transition: color 0.2s;
        }
        .footer-col a:hover {
            color: var(--accent);
        }
        .footer-bottom {
            max-width: 1200px;
            margin: 0 auto;
            padding-top: 24px;
            border-top: 1px solid var(--border);
            text-align: center;
            font-size: 0.85rem;
        }
        @media (max-width: 768px) {
            .footer-content {
                flex-direction: column;
                gap: 32px;
            }
            .footer-links {
                gap: 40px;
                justify-content: space-between;
            }
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar">
        <a href="home" class="nav-logo">Foodie<span>Express</span></a>
        <ul class="nav-menu">
            <li><a href="home" class="nav-link">Home</a></li>
            <li><a href="RestaurantServlet" class="nav-link active">Restaurants</a></li>
            <li><a href="Cart.jsp" class="nav-link">Cart</a></li>
            <li><a href="OrderHistoryServlet" class="nav-link">My Orders</a></li>
            <li><a href="Profile.jsp" class="nav-link">Profile</a></li>
            <li><a href="Logout.jsp" class="nav-link">Logout</a></li>
        </ul>
    </nav>

    <!-- Page Header -->
    <div class="page-header">
        <h1>All Restaurants</h1>
        <p>Discover your next favorite meal</p>
    </div>

    <!-- Controls (Filter & Sort) -->
    <div class="controls-container">
        <!-- Filter Bar -->
        <div class="filter-bar">
            <a href="RestaurantServlet" class="filter-btn">All</a>
            <% java.util.LinkedHashSet<String> cuisines = new java.util.LinkedHashSet<>();
               if (allRestaurants != null) {
                   for (Restaurant r : allRestaurants) {
                       if (r.getCulsinetype() != null) {
                           cuisines.add(r.getCulsinetype());
                       }
                   }
               }
               for (String cuisine : cuisines) { %>
                <a href="RestaurantServlet?cuisine=<%= cuisine %>" class="filter-btn"><%= cuisine %></a>
            <% } %>
        </div>

        <!-- Sort Bar -->
        <div class="sort-bar">
            <span>Sort by: </span>
            <a href="RestaurantServlet?sort=rating" class="filter-btn">&#9733; Rating</a>
            <a href="RestaurantServlet?sort=delivery" class="filter-btn">Delivery Time</a>
            <a href="RestaurantServlet?sort=name" class="filter-btn">Name (A-Z)</a>
        </div>
    </div>

    <!-- Restaurant Grid -->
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
