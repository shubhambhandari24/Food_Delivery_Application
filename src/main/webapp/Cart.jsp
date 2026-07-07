<%@page import="com.tap.model.Cart"%>
<%@page import="com.tap.model.CartItem"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  Cart cart = (Cart) session.getAttribute("cart");
  Integer restaurantId = (Integer) session.getAttribute("restaurantId");
  double grandTotal = 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Your Cart — FoodieExpress</title>
  <meta name="description" content="Review your cart items and proceed to checkout.">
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
      --warning: #f0ad4e;
    }

    *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
    body { background: var(--bg); color: var(--text-primary); font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; line-height: 1.6; min-height: 100vh; display: flex; flex-direction: column; -webkit-font-smoothing: antialiased; }
    a { text-decoration: none; color: inherit; }

    /* ── Navbar ── */
    .navbar { position: sticky; top: 0; z-index: 1000; background: rgba(17,17,17,0.95); backdrop-filter: blur(12px); border-bottom: 1px solid var(--border); height: 70px; display: flex; align-items: center; justify-content: space-between; padding: 0 40px; }
    .nav-logo { font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 1.5rem; color: var(--text-primary); }
    .nav-logo span { color: var(--accent); }
    .nav-menu { list-style: none; display: flex; gap: 32px; align-items: center; }
    .nav-link { font-size: 0.9rem; font-weight: 500; color: var(--text-secondary); transition: color 0.2s; padding: 8px 0; }
    .nav-link:hover { color: var(--text-primary); }
    .nav-link.active { color: var(--accent); position: relative; }
    .nav-link.active::after { content: ''; position: absolute; bottom: -1px; left: 0; right: 0; height: 2px; background: var(--accent); border-radius: 1px; }

    /* ── Cart Layout ── */
    .cart-container { max-width: 800px; margin: 0 auto; width: 100%; padding: 100px 24px 80px; flex: 1; }
    .cart-title { font-weight: 800; font-size: 2.4rem; color: var(--text-primary); margin-bottom: 12px; }
    .cart-subtitle { color: var(--text-secondary); font-size: 0.95rem; margin-bottom: 32px; }

    /* ── Cart Item Card ── */
    .cart-item { background: #1e1e1e; border-radius: 16px; border: 1px solid rgba(255,255,255,0.06); border-left: 3px solid var(--accent); padding: 24px 24px 24px 28px; margin-bottom: 16px; display: flex; align-items: center; justify-content: space-between; gap: 16px; transition: all 0.25s; }
    .cart-item:hover { border-color: rgba(255,255,255,0.12); border-left-color: var(--accent); background: #232323; box-shadow: 0 4px 20px rgba(0,0,0,0.2); }

    .cart-item-info { flex: 1; min-width: 0; }
    .cart-item-name { font-weight: 600; font-size: 1.05rem; color: var(--text-primary); margin-bottom: 4px; }
    .cart-item-meta { color: var(--text-secondary); font-size: 0.85rem; }

    .cart-item-actions { display: flex; align-items: center; gap: 16px; flex-shrink: 0; }

    /* ── Quantity Controls (pill) ── */
    .qty-control { display: flex; align-items: center; border: 1px solid rgba(226,55,68,0.25); border-radius: 10px; overflow: hidden; }
    .qty-btn { width: 36px; height: 36px; display: flex; align-items: center; justify-content: center; background: rgba(226,55,68,0.08); color: var(--accent); font-size: 1.1rem; transition: background 0.2s; text-decoration: none; font-weight: 700; }
    .qty-btn:hover { background: rgba(226,55,68,0.18); }
    .qty-value { width: 40px; text-align: center; font-weight: 700; font-size: 0.95rem; background: transparent; color: var(--text-primary); line-height: 36px; }

    .cart-item-total { font-weight: 700; font-size: 1.15rem; color: var(--accent); white-space: nowrap; }
    .cart-item-remove { color: var(--text-muted); font-size: 1.2rem; transition: color 0.2s; line-height: 1; }
    .cart-item-remove:hover { color: var(--accent); }

    /* ── Order Summary ── */
    .order-summary { background: linear-gradient(135deg, #1a1a1a 0%, #1f1f1f 100%); border-radius: 20px; border: 1px solid rgba(255,255,255,0.08); padding: 32px; margin-top: 32px; box-shadow: 0 8px 32px rgba(0,0,0,0.2); }
    .summary-header { font-weight: 700; font-size: 1.1rem; color: var(--text-primary); margin-bottom: 20px; padding-bottom: 12px; border-bottom: 1px solid var(--border); }
    .summary-row { display: flex; justify-content: space-between; align-items: center; padding: 8px 0; color: var(--text-secondary); font-size: 0.95rem; }
    .summary-divider { border: none; border-top: 1px solid var(--border); margin: 16px 0; }
    .summary-total { display: flex; justify-content: space-between; align-items: center; font-weight: 800; font-size: 1.3rem; color: var(--text-primary); padding: 8px 0; }
    .summary-total span:last-child { color: var(--accent); }

    .cta-btn { display: block; width: 100%; background: linear-gradient(135deg, #E23744 0%, #c62f3b 100%); color: white; padding: 18px; border-radius: 14px; font-weight: 700; font-size: 1.05rem; text-align: center; margin-top: 24px; transition: all 0.25s; letter-spacing: 0.02em; box-shadow: 0 4px 16px rgba(226,55,68,0.2); }
    .cta-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 28px rgba(226,55,68,0.35); }

    .add-more { display: block; text-align: center; color: var(--text-secondary); font-size: 0.9rem; margin-top: 16px; transition: color 0.2s; }
    .add-more:hover { color: var(--accent); }

    /* ── Empty State ── */
    .empty-state { text-align: center; padding: 100px 24px; }
    .empty-state-icon { font-size: 4rem; margin-bottom: 20px; }
    .empty-state h2 { font-weight: 800; font-size: 1.5rem; margin-bottom: 8px; }
    .empty-state p { color: var(--text-secondary); font-size: 0.95rem; margin-bottom: 24px; }
    .empty-state a { color: var(--accent); font-weight: 600; }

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

    /* ── Responsive ── */
    @media (max-width: 768px) {
      .navbar { padding: 0 16px; }
      .nav-menu { gap: 16px; }
      .cart-container { padding: 80px 16px 60px; }
      .cart-title { font-size: 1.8rem; }
      .cart-item { flex-direction: column; align-items: stretch; gap: 12px; }
      .cart-item-actions { justify-content: space-between; }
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
      <li><a href="Cart.jsp" class="nav-link active">Cart</a></li>
      <li><a href="OrderHistoryServlet" class="nav-link">My Orders</a></li>
      <li><a href="Profile.jsp" class="nav-link">Profile</a></li>
      <li><a href="Logout.jsp" class="nav-link">Logout</a></li>
    </ul>
  </nav>

  <div class="cart-container">
    <h1 class="cart-title">Your Cart</h1>

    <% if(cart != null && !cart.getItems().isEmpty()) { %>

      <% for(CartItem item : cart.getItems().values()) {
           grandTotal += item.getgrandTotal();
      %>
        <div class="cart-item">
          <div class="cart-item-info">
            <div class="cart-item-name"><%= item.getName() %></div>
            <div class="cart-item-meta">&#8377;<%= String.format("%.0f", item.getPrice()) %> &times; <%= item.getQuantity() %></div>
          </div>
          <div class="cart-item-actions">
            <div class="qty-control">
              <a href="CartServlet?action=update&menuId=<%= item.getMenuId() %>&restaurantId=<%= item.getRestaurantId() %>&quantity=<%= item.getQuantity() - 1 %>" class="qty-btn">&minus;</a>
              <span class="qty-value"><%= item.getQuantity() %></span>
              <a href="CartServlet?action=update&menuId=<%= item.getMenuId() %>&restaurantId=<%= item.getRestaurantId() %>&quantity=<%= item.getQuantity() + 1 %>" class="qty-btn">&plus;</a>
            </div>
            <span class="cart-item-total">&#8377;<%= String.format("%.0f", item.getgrandTotal()) %></span>
            <a href="CartServlet?action=delete&menuId=<%= item.getMenuId() %>&restaurantId=<%= item.getRestaurantId() %>&quantity=0" class="cart-item-remove" title="Remove">&times;</a>
          </div>
        </div>
      <% } %>

      <!-- Order Summary -->
      <div class="order-summary">
        <div class="summary-row">
          <span>Subtotal</span>
          <span>&#8377;<%= String.format("%.0f", grandTotal) %></span>
        </div>
        <div class="summary-row">
          <span>Delivery Fee</span>
          <span>&#8377;40</span>
        </div>
        <div class="summary-row">
          <span>Platform Fee</span>
          <span>&#8377;10</span>
        </div>
        <hr class="summary-divider">
        <div class="summary-total">
          <span>Total</span>
          <span>&#8377;<%= String.format("%.0f", grandTotal + 50) %></span>
        </div>
        <a href="CheckOut.jsp" class="cta-btn">Proceed to Checkout</a>
        <a href="MenuServlet?restaurantId=<%= restaurantId %>" class="add-more">+ Add more items</a>
      </div>

    <% } else { %>

      <!-- Empty State -->
      <div class="empty-state">
        <div class="empty-state-icon">🛒</div>
        <h2>Your cart is empty</h2>
        <p>Looks like you haven't added anything yet. Start exploring!</p>
        <a href="home">Browse Restaurants</a>
      </div>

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