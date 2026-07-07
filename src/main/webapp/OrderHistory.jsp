<%@page import="com.tap.model.OrderTable"%>
<%@page import="com.tap.model.Customer"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  List<OrderTable> orders = (List<OrderTable>) request.getAttribute("orders");
  Customer customer = (Customer) session.getAttribute("customer");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Order History — FoodieExpress</title>
  <meta name="description" content="View your past orders and track current deliveries on FoodieExpress.">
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

    /* ── Page Header ── */
    .page-header { padding: 100px 40px 32px; text-align: center; }
    .page-header h1 { font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 2.4rem; color: var(--text-primary); }

    /* ── Orders List ── */
    .orders-list { max-width: 900px; margin: 0 auto; width: 100%; padding: 0 40px 80px; flex: 1; }

    /* ── Order Card ── */
    .order-card { background: linear-gradient(145deg, #1a1a1a 0%, #1e1e1e 100%); border-radius: 20px; border: 1px solid rgba(255,255,255,0.08); padding: 32px; margin-bottom: 24px; transition: all 0.25s; box-shadow: 0 4px 16px rgba(0,0,0,0.1); }
    .order-card:hover { border-color: rgba(255,255,255,0.15); box-shadow: 0 8px 24px rgba(0,0,0,0.2); transform: translateY(-2px); }

    .order-header { display: flex; justify-content: space-between; align-items: center; padding-bottom: 16px; border-bottom: 1px solid rgba(255,255,255,0.05); }
    .order-id { font-weight: 700; font-size: 1.1rem; display: flex; align-items: center; gap: 8px; }
    .order-id::before { content: ''; display: inline-block; width: 4px; height: 16px; background: var(--accent); border-radius: 2px; }

    .badge { font-size: 0.75rem; font-weight: 800; padding: 6px 14px; border-radius: 8px; text-transform: uppercase; letter-spacing: 0.05em; }
    .badge-delivered { background: rgba(72,196,121,0.15); color: #48c479; }
    .badge-cancelled { background: rgba(226,55,68,0.15); color: #E23744; }
    .badge-preparing { background: rgba(240,173,78,0.15); color: #f0ad4e; }
    .badge-default { background: rgba(255,255,255,0.08); color: #aaa; }

    .order-details { margin-top: 20px; display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
    .detail-item { font-size: 0.9rem; }
    .detail-label { color: var(--text-secondary); font-weight: 700; text-transform: uppercase; letter-spacing: 0.05em; font-size: 0.75rem; }
    .detail-value { color: var(--text-primary); margin-top: 6px; font-weight: 500; }

    .order-footer { margin-top: 24px; padding-top: 20px; border-top: 1px dashed rgba(255,255,255,0.1); display: flex; justify-content: space-between; align-items: center; }
    .order-footer-label { color: var(--text-secondary); font-size: 0.95rem; font-weight: 600; }
    .order-footer-total { font-weight: 800; font-size: 1.3rem; color: var(--accent); }

    /* ── Empty State ── */
    .empty-state { background: var(--surface); border-radius: 16px; border: 1px solid var(--border); padding: 60px 28px; text-align: center; }
    .empty-state-icon { font-size: 2.5rem; margin-bottom: 16px; opacity: 0.4; }
    .empty-state-title { font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 1.3rem; margin-bottom: 8px; }
    .empty-state-text { color: #999; font-size: 0.9rem; margin-bottom: 24px; }
    .empty-state-link { display: inline-block; background: var(--accent); color: #fff; padding: 12px 28px; border-radius: 10px; font-weight: 600; font-size: 0.9rem; transition: background 0.2s; }
    .empty-state-link:hover { background: var(--accent-hover); }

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

    /* ── Animations ── */
    @keyframes fadeUp { from { opacity: 0; transform: translateY(16px); } to { opacity: 1; transform: translateY(0); } }
    .order-card { animation: fadeUp 0.4s ease both; }
    .order-card:nth-child(2) { animation-delay: 0.05s; }
    .order-card:nth-child(3) { animation-delay: 0.1s; }
    .order-card:nth-child(4) { animation-delay: 0.15s; }
    .order-card:nth-child(5) { animation-delay: 0.2s; }

    /* ── Responsive ── */
    @media (max-width: 600px) {
      .navbar { padding: 0 20px; }
      .nav-menu { gap: 16px; }
      .page-header { padding: 80px 20px 24px; }
      .page-header h1 { font-size: 1.8rem; }
      .orders-list { padding: 0 16px 60px; }
      .order-details { grid-template-columns: 1fr 1fr; }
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
      <li><a href="OrderHistoryServlet" class="nav-link active">My Orders</a></li>
      <li><a href="Profile.jsp" class="nav-link">Profile</a></li>
      <li><a href="Logout.jsp" class="nav-link">Logout</a></li>
    </ul>
  </nav>

  <!-- Page Header -->
  <div class="page-header">
    <h1>Order History</h1>
  </div>

  <!-- Orders List -->
  <div class="orders-list">
    <% if (orders != null && !orders.isEmpty()) { %>
      <% for (OrderTable order : orders) { %>
        <%
          String status = order.getStatus();
          String badgeClass = "badge-default";
          if ("Delivered".equalsIgnoreCase(status)) {
            badgeClass = "badge-delivered";
          } else if ("Cancelled".equalsIgnoreCase(status)) {
            badgeClass = "badge-cancelled";
          } else if ("Preparing".equalsIgnoreCase(status)) {
            badgeClass = "badge-preparing";
          }
        %>
        <div class="order-card">
          <div class="order-header">
            <span class="order-id">Order #<%= order.getOrderId() %></span>
            <span class="badge <%= badgeClass %>"><%= status %></span>
          </div>
          <div class="order-details">
            <div class="detail-item">
              <div class="detail-label">Restaurant</div>
              <div class="detail-value">#<%= order.getRestaurantId() %></div>
            </div>
            <div class="detail-item">
              <div class="detail-label">Date</div>
              <div class="detail-value"><%= order.getOrderDate() %></div>
            </div>
            <div class="detail-item">
              <div class="detail-label">Payment</div>
              <div class="detail-value"><%= order.getPaymentMethod() %></div>
            </div>
          </div>
          <div class="order-footer">
            <span class="order-footer-label">Total</span>
            <span class="order-footer-total">&#8377;<%= String.format("%.0f", order.getTotalAmount()) %></span>
          </div>
        </div>
      <% } %>
    <% } else { %>
      <div class="empty-state">
        <div class="empty-state-icon">&#128722;</div>
        <div class="empty-state-title">No Orders Yet</div>
        <p class="empty-state-text">You haven't placed any orders. Explore restaurants and start ordering!</p>
        <a href="home" class="empty-state-link">Browse Restaurants</a>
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
