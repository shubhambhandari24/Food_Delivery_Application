<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Order Confirmed — FoodieExpress</title>
  <meta name="description" content="Your order has been placed successfully on FoodieExpress.">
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

    /* ── Main Content ── */
    .confirm-wrapper { flex: 1; min-height: calc(100vh - 70px); display: flex; align-items: center; justify-content: center; padding: 40px 24px; }

    /* ── Confirmation Card ── */
    .confirm-card { background: var(--surface); border-radius: 24px; border: 1px solid var(--border); padding: 60px 48px; text-align: center; max-width: 450px; width: 90%; animation: fadeUp 0.5s ease both; }

    .success-icon { width: 80px; height: 80px; border-radius: 50%; background: rgba(72,196,121,0.12); border: 2px solid #48c479; display: flex; align-items: center; justify-content: center; margin: 0 auto 28px; animation: scaleIn 0.4s ease 0.2s both; }
    .success-icon-check { font-size: 2rem; color: #48c479; line-height: 1; }

    .confirm-heading { font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 2rem; margin-bottom: 12px; color: var(--text-primary); }

    .confirm-subtext { font-size: 0.95rem; color: #999; line-height: 1.6; margin-bottom: 36px; }

    .btn-primary { display: block; background: var(--accent); color: #fff; padding: 16px; border-radius: 12px; font-weight: 600; font-size: 1rem; font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; margin-bottom: 12px; transition: background 0.2s, transform 0.1s; text-align: center; }
    .btn-primary:hover { background: var(--accent-hover); }
    .btn-primary:active { transform: scale(0.985); }

    .btn-secondary { display: inline-block; color: #999; font-size: 0.9rem; transition: color 0.2s; padding: 4px 0; }
    .btn-secondary:hover { color: #fff; }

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
    @keyframes fadeUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
    @keyframes scaleIn { from { opacity: 0; transform: scale(0.6); } to { opacity: 1; transform: scale(1); } }

    /* ── Responsive ── */
    @media (max-width: 600px) {
      .navbar { padding: 0 20px; }
      .nav-menu { gap: 16px; }
      .confirm-card { padding: 44px 28px; }
      .confirm-heading { font-size: 1.6rem; }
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

  <!-- Confirmation Content -->
  <div class="confirm-wrapper">
    <div class="confirm-card">
      <div class="success-icon">
        <span class="success-icon-check">&#10003;</span>
      </div>
      <h1 class="confirm-heading">Order Confirmed!</h1>
      <p class="confirm-subtext">Your order has been placed successfully and is being prepared. You can track your order status from the orders page.</p>
      <a href="OrderHistoryServlet" class="btn-primary">View My Orders</a>
      <a href="home" class="btn-secondary">Back to Home</a>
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