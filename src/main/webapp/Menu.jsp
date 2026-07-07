<%@page import="com.tap.model.Menu"%>
<%@page import="com.tap.model.Restaurant"%>
<%@page import="com.tap.DAOImple.RestaurantDAOimple"%>
<%@page import="java.util.List"%>
<%@page import="java.util.LinkedHashSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  List<Menu> allMenus = (List<Menu>) request.getAttribute("allMenus");
  
  // Fetch Restaurant details dynamically
  String resIdParam = request.getParameter("restaurantId");
  Restaurant restaurant = null;
  if(resIdParam != null && !resIdParam.isEmpty()) {
      RestaurantDAOimple rdao = new RestaurantDAOimple();
      restaurant = rdao.getRestaurant(Integer.parseInt(resIdParam));
  }
  LinkedHashSet<String> categories = new LinkedHashSet<>();
  String topItem = "";
  double topPrice = 0;
  if(allMenus != null) {
    for(Menu m : allMenus) {
      if(m.getCategory() != null && !m.getCategory().isEmpty())
        categories.add(m.getCategory());
      if(m.getPrice() > topPrice && m.getIsAvailable()) {
        topPrice = m.getPrice();
        topItem = m.getItemName();
      }
    }
  }
  String restName = (restaurant != null) ? restaurant.getName() : "Restaurant";
  String restCuisine = (restaurant != null) ? restaurant.getCulsinetype() : "Multi-Cuisine";
  double restRating = (restaurant != null) ? restaurant.getRating() : 0;
  int restDelivery = (restaurant != null) ? restaurant.getDeliveryTime() : 30;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= restName %> — Menu | FoodieExpress</title>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
    :root {
      --bg: #111111; --surface: #1A1A1A; --surface-elevated: #222222;
      --text-primary: #FFFFFF; --text-secondary: #999999; --text-muted: #666666;
      --accent: #E23744; --accent-hover: #c62f3b;
      --border: rgba(255,255,255,0.08); --border-hover: rgba(255,255,255,0.15);
      --success: #48c479; --warning: #f0ad4e;
    }
    *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }
    body { background:var(--bg); color:var(--text-primary); font-family:'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif; line-height:1.6; min-height:100vh; display:flex; flex-direction:column; -webkit-font-smoothing:antialiased; }
    a { text-decoration:none; color:inherit; }

    /* ── Navbar ── */
    .navbar { position:sticky; top:0; z-index:1000; background:rgba(17,17,17,0.95); backdrop-filter:blur(12px); border-bottom:1px solid var(--border); height:70px; display:flex; align-items:center; justify-content:space-between; padding:0 40px; }
    .nav-logo { font-weight:800; font-size:1.5rem; color:var(--text-primary); }
    .nav-logo span { color:var(--accent); }
    .nav-menu { list-style:none; display:flex; gap:32px; align-items:center; }
    .nav-link { font-size:0.9rem; font-weight:500; color:var(--text-secondary); transition:color 0.2s; padding:8px 0; }
    .nav-link:hover { color:var(--text-primary); }

    /* ── Menu Hero Banner ── */
    .menu-hero {
      position: relative; min-height: 320px; display: flex; align-items: flex-end;
      overflow: hidden; margin-bottom: 0;
    }
    .menu-hero-bg {
      position: absolute; inset: 0;
      background: url('images/menu_hero.jpg') center/cover no-repeat;
      filter: brightness(0.45);
      animation: subtleZoom 20s ease-in-out infinite alternate;
    }
    @keyframes subtleZoom {
      0% { transform: scale(1); }
      100% { transform: scale(1.06); }
    }
    .menu-hero-overlay {
      position: absolute; inset: 0;
      background: linear-gradient(to top, rgba(17,17,17,1) 0%, rgba(17,17,17,0.3) 50%, rgba(17,17,17,0.1) 100%);
    }
    .menu-hero-content {
      position: relative; z-index: 2; width: 100%; max-width: 1200px;
      margin: 0 auto; padding: 40px; display: flex; align-items: flex-end; justify-content: space-between; gap: 24px;
    }
    .menu-hero-info h1 {
      font-weight: 800; font-size: 2.6rem; color: #fff; margin-bottom: 8px; line-height: 1.15;
    }
    .menu-hero-meta {
      display: flex; gap: 20px; align-items: center; flex-wrap: wrap;
      font-size: 0.9rem; color: rgba(255,255,255,0.7); margin-top: 8px;
    }
    .menu-hero-meta span { display: flex; align-items: center; gap: 6px; }
    .meta-badge {
      background: rgba(226,55,68,0.15); color: var(--accent);
      padding: 6px 14px; border-radius: 8px; font-weight: 700; font-size: 0.8rem;
    }
    .top-dish {
      background: rgba(255,255,255,0.08); backdrop-filter: blur(12px);
      border: 1px solid rgba(255,255,255,0.1); border-radius: 16px;
      padding: 20px 28px; text-align: center; flex-shrink: 0;
    }
    .top-dish-label { font-size: 0.7rem; text-transform: uppercase; letter-spacing: 0.06em; color: var(--accent); font-weight: 700; margin-bottom: 6px; }
    .top-dish-name { font-weight: 700; font-size: 1rem; color: #fff; }
    .top-dish-price { color: var(--accent); font-weight: 800; font-size: 1.2rem; margin-top: 4px; }

    /* ── Filter Bar ── */
    .filter-section {
      max-width: 1200px; margin: 32px auto 0; padding: 0 40px; display: flex;
      flex-wrap: wrap; gap: 8px; align-items: center;
    }
    .filter-btn {
      display: inline-block; background: var(--surface); border: 1px solid var(--border);
      border-radius: 10px; padding: 10px 22px; color: var(--text-secondary);
      font-size: 0.85rem; font-weight: 500; cursor: pointer; transition: all 0.2s;
      font-family: 'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif;
    }
    .filter-btn:hover { border-color: var(--border-hover); color: var(--text-primary); }
    .filter-btn.active { background: var(--accent); color: white; border-color: var(--accent); }

    /* ── Menu Grid ── */
    .menu-grid {
      max-width: 1200px; margin: 32px auto 80px; padding: 0 40px;
      display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 28px;
    }
    .menu-card {
      background: var(--surface); border: 1px solid var(--border); border-radius: 16px;
      overflow: hidden; transition: transform 0.25s, border-color 0.25s, box-shadow 0.25s;
    }
    .menu-card:hover { transform: translateY(-4px); border-color: var(--border-hover); box-shadow: 0 12px 40px rgba(0,0,0,0.3); }
    .menu-card img { width: 100%; height: 180px; object-fit: cover; display: block; }
    .menu-card-body { padding: 20px; }
    .menu-card-category { font-size: 0.7rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.05em; color: var(--text-muted); margin-bottom: 6px; }
    .menu-card-name { font-size: 1.05rem; font-weight: 600; margin-bottom: 8px; }
    .menu-card-footer { display: flex; align-items: center; justify-content: space-between; margin-top: 4px; }
    .menu-card-price { font-size: 1.15rem; font-weight: 700; color: var(--text-primary); }
    .add-btn {
      background: var(--accent); color: white; padding: 8px 20px; border-radius: 10px;
      font-weight: 600; font-size: 0.85rem; transition: all 0.2s; display: inline-block;
    }
    .add-btn:hover { background: var(--accent-hover); transform: translateY(-1px); }
    .badge-avail { font-size: 0.7rem; font-weight: 700; padding: 4px 10px; border-radius: 6px; text-transform: uppercase; }
    .badge-yes { background: rgba(72,196,121,0.12); color: #48c479; }
    .badge-no { background: rgba(226,55,68,0.12); color: #E23744; }
    .menu-card.unavailable { opacity: 0.45; }
    .menu-card.unavailable .add-btn { pointer-events: none; background: #333; }

    .empty-state { text-align:center; padding:60px 20px; color:var(--text-muted); font-size:1.1rem; grid-column:1/-1; }

    /* ── Rich Footer ── */
    .footer { margin-top:auto; border-top:1px solid var(--border); background:rgba(17,17,17,0.5); padding:60px 40px 24px; color:var(--text-muted); font-size:0.9rem; }
    .footer-content { max-width:1200px; margin:0 auto; display:flex; flex-wrap:wrap; gap:40px; justify-content:space-between; margin-bottom:40px; }
    .footer-brand { flex:1; min-width:250px; max-width:400px; }
    .footer-brand p { line-height:1.6; }
    .footer-links { display:flex; gap:60px; flex-wrap:wrap; }
    .footer-col { display:flex; flex-direction:column; gap:12px; }
    .footer-col h4 { color:var(--text-primary); font-weight:600; font-size:1rem; margin-bottom:8px; }
    .footer-col a { transition:color 0.2s; }
    .footer-col a:hover { color:var(--accent); }
    .footer-bottom { max-width:1200px; margin:0 auto; padding-top:24px; border-top:1px solid var(--border); text-align:center; font-size:0.85rem; }

    @media (max-width:768px) {
      .menu-hero-content { flex-direction:column; align-items:flex-start; }
      .menu-grid { grid-template-columns:1fr; padding:0 16px 60px; }
      .navbar { padding:0 16px; }
      .nav-menu { gap:16px; }
      .menu-hero-info h1 { font-size:1.8rem; }
      .footer-content { flex-direction:column; }
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar">
    <a href="home" class="nav-logo">Foodie<span>Express</span></a>
    <ul class="nav-menu">
      <li><a href="home" class="nav-link">Home</a></li>
      <li><a href="RestaurantServlet" class="nav-link">Restaurants</a></li>
      <li><a href="Cart.jsp" class="nav-link">Cart</a></li>
      <li><a href="OrderHistoryServlet" class="nav-link">My Orders</a></li>
      <li><a href="Profile.jsp" class="nav-link">Profile</a></li>
      <li><a href="Logout.jsp" class="nav-link">Logout</a></li>
    </ul>
  </nav>

  <!-- Menu Hero Banner -->
  <section class="menu-hero">
    <div class="menu-hero-bg"></div>
    <div class="menu-hero-overlay"></div>
    <div class="menu-hero-content">
      <div class="menu-hero-info">
        <h1><%= restName %></h1>
        <div class="menu-hero-meta">
          <span class="meta-badge"><%= restCuisine %></span>
          <span>&#9733; <%= restRating %></span>
          <span>&#128337; <%= restDelivery %> min delivery</span>
          <span><%= allMenus != null ? allMenus.size() : 0 %> items</span>
        </div>
      </div>
      <% if(!topItem.isEmpty()) { %>
      <div class="top-dish">
        <div class="top-dish-label">&#127942; Most Popular</div>
        <div class="top-dish-name"><%= topItem %></div>
        <div class="top-dish-price">&#8377;<%= String.format("%.0f", topPrice) %></div>
      </div>
      <% } %>
    </div>
  </section>

  <!-- Category Filter -->
  <div class="filter-section">
    <button class="filter-btn active" data-cat="all" onclick="filterMenu(this.dataset.cat)">All</button>
    <% for(String cat : categories) { %>
      <button class="filter-btn" data-cat="<%= cat %>" onclick="filterMenu(this.dataset.cat)"><%= cat %></button>
    <% } %>
  </div>

  <!-- Menu Grid -->
  <div class="menu-grid">
    <% if (allMenus != null && !allMenus.isEmpty()) {
         for (Menu m : allMenus) {
           boolean avail = m.getIsAvailable(); %>
      <div class="menu-card<%= avail ? "" : " unavailable" %>" data-category="<%= m.getCategory() %>">
        <img src="<%= m.getImagepath() %>" alt="<%= m.getItemName() %>"
             onerror="this.style.background='linear-gradient(135deg,#1A1A1A,#2a2a2a)';this.style.height='180px'">
        <div class="menu-card-body">
          <div class="menu-card-category"><%= m.getCategory() %></div>
          <div class="menu-card-name"><%= m.getItemName() %></div>
          <span class="badge-avail <%= avail ? "badge-yes" : "badge-no" %>"><%= avail ? "Available" : "Unavailable" %></span>
          <div class="menu-card-footer">
            <span class="menu-card-price">&#8377;<%= String.format("%.0f", m.getPrice()) %></span>
            <a href="CartServlet?action=add&menuId=<%= m.getMenuId() %>&restaurantId=<%= m.getRestaurantId() %>&quantity=1" class="add-btn">Add +</a>
          </div>
        </div>
      </div>
    <%   }
       } else { %>
      <div class="empty-state">No menu items available right now.</div>
    <% } %>
  </div>

  <!-- Footer -->
  <footer class="footer">
    <div class="footer-content">
      <div class="footer-brand">
        <div class="nav-logo" style="margin-bottom:16px;">Foodie<span style="color:var(--accent);">Express</span></div>
        <p>Delivering your favorite meals, right to your doorstep. Fresh, fast, and reliable.</p>
      </div>
      <div class="footer-links">
        <div class="footer-col"><h4>Company</h4><a href="#">About Us</a><a href="#">Careers</a><a href="#">Blog</a></div>
        <div class="footer-col"><h4>Legal</h4><a href="#">Terms & Conditions</a><a href="#">Privacy Policy</a><a href="#">Cookie Policy</a></div>
        <div class="footer-col"><h4>Contact</h4><a href="#">Help & Support</a><a href="#">Partner with us</a><a href="#">Ride with us</a></div>
      </div>
    </div>
    <div class="footer-bottom">&copy; 2026 FoodieExpress. All rights reserved.</div>
  </footer>

  <script>
    function filterMenu(cat) {
      document.querySelectorAll('.menu-card').forEach(function(c) {
        c.style.display = (cat === 'all' || c.dataset.category === cat) ? '' : 'none';
      });
      document.querySelectorAll('.filter-btn').forEach(function(b) {
        b.classList.toggle('active', b.dataset.cat === cat);
      });
    }
  </script>

</body>
</html>
