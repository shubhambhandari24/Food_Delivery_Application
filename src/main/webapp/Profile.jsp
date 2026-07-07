<%@page import="com.tap.model.Customer"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  Customer customer = (Customer) session.getAttribute("customer");
  if (customer == null) { response.sendRedirect("Login.jsp"); return; }
  String nameVal = customer.getName() != null ? customer.getName() : "";
  String firstLetter = nameVal.length() > 0 ? String.valueOf(nameVal.charAt(0)).toUpperCase() : "?";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Profile — FoodieExpress</title>
  <meta name="description" content="Manage your FoodieExpress profile, update your name, email, address, and password.">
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

    /* ── Profile Section ── */
    .profile-section { max-width: 800px; margin: 0 auto; width: 100%; padding: 0 40px 80px; flex: 1; }

    .profile-card { background: linear-gradient(145deg, #1a1a1a 0%, #1e1e1e 100%); border-radius: 20px; border: 1px solid rgba(255,255,255,0.08); padding: 48px; box-shadow: 0 4px 24px rgba(0,0,0,0.15); animation: fadeUp 0.45s ease both; }

    /* ── Avatar ── */
    .avatar-wrapper { display: flex; align-items: center; gap: 24px; margin-bottom: 40px; padding-bottom: 32px; border-bottom: 1px solid var(--border); }
    .avatar { width: 90px; height: 90px; border-radius: 50%; background: linear-gradient(135deg, rgba(226,55,68,0.15) 0%, rgba(226,55,68,0.05) 100%); border: 2px solid rgba(226,55,68,0.3); display: flex; align-items: center; justify-content: center; flex-shrink: 0; box-shadow: 0 8px 24px rgba(226,55,68,0.15); }
    .avatar-letter { font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; font-weight: 800; font-size: 2.5rem; color: var(--accent); }
    .avatar-info h2 { font-size: 1.6rem; font-weight: 700; margin-bottom: 4px; }
    .avatar-info p { color: var(--text-secondary); font-size: 0.95rem; }

    /* ── Form ── */
    .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; margin-bottom: 24px; }
    @media (max-width: 600px) { .form-grid { grid-template-columns: 1fr; } }
    
    .field-group { margin-bottom: 24px; }
    .field-group.full-width { grid-column: 1 / -1; margin-bottom: 0; }
    .field-label { display: block; font-size: 0.8rem; font-weight: 600; color: #999; text-transform: uppercase; letter-spacing: 0.05em; margin-bottom: 10px; }
    .field-input,
    .field-textarea { width: 100%; background: #252525; border: 1px solid rgba(255,255,255,0.1); border-radius: 12px; padding: 16px 20px; color: #fff; font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; font-size: 0.95rem; outline: none; transition: border-color 0.25s, box-shadow 0.25s, background 0.25s; }
    .field-input:focus,
    .field-textarea:focus { border-color: var(--accent); box-shadow: 0 0 0 3px rgba(226,55,68,0.15); background: #2a2a2a; }
    .field-textarea { resize: vertical; min-height: 100px; line-height: 1.5; }

    .btn-save { width: 100%; max-width: 300px; background: linear-gradient(135deg, #E23744, #c62f3b); color: #fff; padding: 16px 32px; border-radius: 12px; font-weight: 700; font-size: 1rem; border: none; cursor: pointer; font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; transition: all 0.25s; margin-top: 32px; display: block; margin-left: auto; letter-spacing: 0.02em; box-shadow: 0 4px 16px rgba(226,55,68,0.2); }
    .btn-save:hover { transform: translateY(-2px); box-shadow: 0 8px 28px rgba(226,55,68,0.35); }
    .btn-save:active { transform: translateY(0); }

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

    /* ── Responsive ── */
    @media (max-width: 600px) {
      .navbar { padding: 0 20px; }
      .nav-menu { gap: 16px; }
      .page-header { padding: 80px 20px 24px; }
      .page-header h1 { font-size: 1.8rem; }
      .profile-section { padding: 0 16px 60px; }
      .profile-card { padding: 28px; }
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
      <li><a href="Profile.jsp" class="nav-link active">Profile</a></li>
      <li><a href="Logout.jsp" class="nav-link">Logout</a></li>
    </ul>
  </nav>

  <!-- Page Header -->
  <div class="page-header">
    <h1>My Profile</h1>
  </div>

  <!-- Profile Section -->
  <main class="profile-section">
    <div class="profile-card">
      <div class="avatar-wrapper">
          <div class="avatar">
            <span class="avatar-letter"><%= customer.getName().substring(0, 1).toUpperCase() %></span>
          </div>
          <div class="avatar-info">
            <h2><%= customer.getName() %></h2>
            <p>Member since 2026</p>
          </div>
      </div>

      <form action="UpdateProfileServlet" method="post">
        <div class="form-grid">
            <div class="field-group">
              <label class="field-label">Full Name</label>
              <input type="text" class="field-input" name="name" value="<%= customer.getName() %>" required>
            </div>

            <div class="field-group">
              <label class="field-label">Email Address</label>
              <input type="email" class="field-input" name="email" value="<%= customer.getEmail_id() %>" required>
            </div>
            
            <div class="field-group">
              <label class="field-label">Password</label>
              <input type="password" class="field-input" name="password" value="<%= customer.getPassword() %>">
            </div>
        </div>

        <div class="field-group full-width">
          <label class="field-label">Delivery Address</label>
          <textarea class="field-textarea" name="address" required><%= customer.getAddress() != null ? customer.getAddress() : "" %></textarea>
        </div>

        <button type="submit" class="btn-save">Save Changes</button>
      </form>
    </div>
  </main>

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
