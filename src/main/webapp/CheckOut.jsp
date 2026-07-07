<%@page import="com.tap.model.Cart"%>
<%@page import="com.tap.model.CartItem"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  Cart cart = (Cart) session.getAttribute("cart");
  int restaurantId = 0;
  try { restaurantId = (Integer) session.getAttribute("restaurantId"); } catch(Exception e) {}
  double totalAmount = 0;
  if(cart != null) {
    for(CartItem item : cart.getItems().values()) {
      totalAmount += item.getgrandTotal();
    }
  }
  double finalAmt = totalAmount + 40 + 10;
  session.setAttribute("finalAmt", finalAmt);
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Checkout — FoodieExpress</title>
  <meta name="description" content="Complete your order with delivery details and payment.">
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

    /* ── Checkout Grid ── */
    .checkout-grid { max-width: 1040px; margin: 0 auto; width: 100%; padding: 100px 40px 80px; display: grid; grid-template-columns: 1.4fr 1fr; gap: 40px; align-items: start; flex: 1; }

    /* ── Cards ── */
    .card { background: linear-gradient(145deg, #1a1a1a 0%, #1e1e1e 100%); border-radius: 20px; border: 1px solid rgba(255,255,255,0.08); padding: 36px; box-shadow: 0 4px 24px rgba(0,0,0,0.15); }
    .card-title { font-size: 1.2rem; font-weight: 700; color: var(--text-primary); margin-bottom: 28px; padding-bottom: 16px; border-bottom: 1px solid var(--border); display: flex; align-items: center; gap: 10px; }
    .card-title::before { content: ''; display: inline-block; width: 4px; height: 20px; background: var(--accent); border-radius: 2px; }

    /* ── Form Fields ── */
    .field-group { margin-bottom: 24px; }
    .field-group:last-of-type { margin-bottom: 0; }
    .field-label { display: block; font-size: 0.8rem; font-weight: 600; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.05em; margin-bottom: 10px; }

    .field-input,
    .field-textarea,
    .field-select {
      width: 100%;
      background: #252525;
      border: 1px solid rgba(255,255,255,0.1);
      border-radius: 12px;
      padding: 16px 20px;
      color: white;
      font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
      font-size: 0.95rem;
      outline: none;
      transition: border-color 0.25s, box-shadow 0.25s, background 0.25s;
    }
    .field-input:focus,
    .field-textarea:focus,
    .field-select:focus {
      border-color: var(--accent);
      box-shadow: 0 0 0 3px rgba(226,55,68,0.15);
      background: #2a2a2a;
    }
    .field-input::placeholder,
    .field-textarea::placeholder { color: var(--text-muted); }

    .field-textarea { resize: vertical; min-height: 80px; }

    .field-select {
      appearance: none; -webkit-appearance: none; -moz-appearance: none;
      padding-right: 40px;
      background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%23999' stroke-width='1.5' fill='none' stroke-linecap='round' stroke-linejoin='round'/%3E%3C/svg%3E");
      background-repeat: no-repeat; background-position: right 16px center; cursor: pointer;
    }
    .field-select option { background: #222; color: white; }

    /* ── Order Summary (right column) ── */
    .summary-card { position: sticky; top: 90px; }
    .summary-item { display: flex; justify-content: space-between; align-items: center; font-size: 0.9rem; color: var(--text-secondary); padding: 10px 0; border-bottom: 1px solid rgba(255,255,255,0.04); }
    .summary-item:last-of-type { border-bottom: none; }
    .summary-item-name { flex: 1; min-width: 0; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; margin-right: 12px; }
    .summary-item-price { white-space: nowrap; font-weight: 500; }

    .summary-divider { border: none; border-top: 1px solid var(--border); margin: 16px 0; }

    .summary-row { display: flex; justify-content: space-between; align-items: center; padding: 6px 0; font-size: 0.9rem; color: var(--text-secondary); }
    .summary-total { display: flex; justify-content: space-between; align-items: center; font-weight: 800; font-size: 1.3rem; color: var(--text-primary); padding: 8px 0; }
    .summary-total span:last-child { color: var(--accent); }

    .cta-btn {
      width: 100%; background: linear-gradient(135deg, #E23744, #c62f3b); color: white;
      padding: 18px; border-radius: 14px; border: none;
      font-family: 'SamsungOne','Samsung Sharp Sans','Plus Jakarta Sans',sans-serif;
      font-weight: 700; font-size: 1.05rem; cursor: pointer; margin-top: 24px;
      transition: all 0.25s; display: block; text-align: center; letter-spacing: 0.02em;
      box-shadow: 0 4px 16px rgba(226,55,68,0.2);
    }
    .cta-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 28px rgba(226,55,68,0.35); }

    .back-link { display: block; text-align: center; color: var(--text-secondary); font-size: 0.9rem; margin-top: 16px; transition: color 0.2s; }
    .back-link:hover { color: var(--accent); }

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
      .checkout-grid { grid-template-columns: 1fr; padding: 80px 16px 60px; gap: 24px; }
      .navbar { padding: 0 16px; }
      .nav-menu { gap: 16px; }
      .summary-card { position: static; }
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

  <div class="checkout-grid">

    <!-- LEFT COLUMN — Delivery Details -->
    <div class="card">
      <h2 class="card-title">Delivery Details</h2>
      <form id="checkoutForm" action="CheckOutServlet" method="post">
        <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
        <input type="hidden" name="totalAmount" value="<%= finalAmt %>">

        <div class="field-group">
          <label class="field-label" for="name">Full Name</label>
          <input type="text" id="name" name="name" class="field-input" placeholder="Enter your full name" required>
        </div>

        <div class="field-group">
          <label class="field-label" for="phone">Phone</label>
          <input type="tel" id="phone" name="phone" class="field-input" placeholder="Enter your phone number" required>
        </div>

        <div class="field-group">
          <label class="field-label" for="address">Delivery Address</label>
          <textarea id="address" name="address" class="field-textarea" rows="3" placeholder="Enter your full delivery address" required></textarea>
        </div>

        <div class="field-group">
          <label class="field-label" for="payment">Payment Method</label>
          <select id="payment" name="payment" class="field-select">
            <option value="COD">Cash on Delivery</option>
            <option value="Credit Card">Credit Card</option>
            <option value="Debit Card">Debit Card</option>
          </select>
        </div>
      </form>
    </div>

    <!-- RIGHT COLUMN — Order Summary -->
    <div class="card summary-card">
      <h2 class="card-title">Order Summary</h2>

      <% if(cart != null && !cart.getItems().isEmpty()) { %>
        <% for(CartItem item : cart.getItems().values()) { %>
          <div class="summary-item">
            <span class="summary-item-name"><%= item.getName() %> &times; <%= item.getQuantity() %></span>
            <span class="summary-item-price">&#8377;<%= String.format("%.0f", item.getgrandTotal()) %></span>
          </div>
        <% } %>
      <% } %>

      <hr class="summary-divider">

      <div class="summary-row">
        <span>Subtotal</span>
        <span>&#8377;<%= String.format("%.0f", totalAmount) %></span>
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
        <span>&#8377;<%= String.format("%.0f", finalAmt) %></span>
      </div>

      <button type="submit" form="checkoutForm" class="cta-btn">Place Order &mdash; &#8377;<%= String.format("%.0f", finalAmt) %></button>
      <a href="Cart.jsp" class="back-link">&larr; Back to Cart</a>
    </div>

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