<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Create your FoodieExpress account — delicious food delivered to your door.">
    <title>Sign Up — FoodieExpress</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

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
        }

        html, body {
            height: 100%;
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
            background: var(--bg);
            color: var(--text-primary);
            overflow-x: hidden;
        }

        /* ── Ken Burns Background ── */
        .bg-wrap {
            position: fixed;
            inset: 0;
            z-index: 0;
            animation: kenBurns 25s ease-in-out infinite;
            will-change: transform;
        }

        .bg-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        @keyframes kenBurns {
            0%   { transform: scale(1) translate(0, 0); }
            50%  { transform: scale(1.08) translate(-1%, -1%); }
            100% { transform: scale(1) translate(0, 0); }
        }

        /* dark overlay */
        .bg-overlay {
            position: fixed;
            inset: 0;
            z-index: 1;
            background: rgba(0, 0, 0, 0.65);
        }

        /* ── Floating Food Emojis ── */
        .food-emoji {
            position: fixed;
            z-index: 2;
            pointer-events: none;
            animation: floatUp linear infinite;
            will-change: transform, opacity;
        }

        @keyframes floatUp {
            0%   { transform: translateY(100vh) rotate(0deg); opacity: 0; }
            10%  { opacity: 0.2; }
            80%  { opacity: 0.2; }
            100% { transform: translateY(-120px) rotate(360deg); opacity: 0; }
        }

        /* ── Page Wrapper ── */
        .page-wrapper {
            position: relative;
            z-index: 3;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 24px;
        }

        /* ── Card ── */
        .card {
            max-width: 420px;
            width: 90%;
            background: rgba(17, 17, 17, 0.88);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 44px 40px;
            box-shadow: 0 16px 48px rgba(0, 0, 0, 0.5);
            animation: cardIn 0.7s cubic-bezier(0.16, 1, 0.3, 1) both;
        }

        @keyframes cardIn {
            from { opacity: 0; transform: translateY(30px) scale(0.97); }
            to   { opacity: 1; transform: translateY(0) scale(1); }
        }

        /* ── Logo ── */
        .logo {
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif; font-weight: 800;
            font-size: 1.8rem;
            color: var(--text-primary);
            text-align: center;
            margin-bottom: 8px;
        }

        .logo .accent-dot {
            color: var(--accent);
        }

        /* ── Headings ── */
        .heading {
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
            font-size: 1.6rem;
            font-weight: 700;
            color: var(--text-primary);
            text-align: center;
            margin-bottom: 4px;
        }

        .subtext {
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
            font-size: 0.9rem;
            color: var(--text-secondary);
            text-align: center;
            margin-bottom: 32px;
        }

        /* ── Form ── */
        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-bottom: 8px;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            background: var(--surface-elevated);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            padding: 16px 20px;
            color: var(--text-primary);
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
            font-size: 0.95rem;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        .form-group select {
            appearance: none;
            -webkit-appearance: none;
            cursor: pointer;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%23999' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 20px center;
            padding-right: 44px;
        }

        .form-group select option {
            background: #222;
            color: #fff;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 56px;
        }

        .form-group input::placeholder,
        .form-group textarea::placeholder {
            color: var(--text-muted);
        }

        .form-group input:focus,
        .form-group textarea:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(226, 55, 68, 0.15);
        }

        /* ── CTA Button ── */
        .btn-cta {
            display: block;
            width: 100%;
            background: var(--accent);
            color: var(--text-primary);
            border: none;
            border-radius: 12px;
            padding: 16px;
            font-family: 'SamsungOne', 'Samsung Sharp Sans', 'Plus Jakarta Sans', sans-serif;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 8px;
        }

        .btn-cta:hover {
            background: var(--accent-hover);
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(226, 55, 68, 0.3);
        }

        .btn-cta:active {
            transform: translateY(0);
        }

        /* ── Footer Link ── */
        .footer-link {
            text-align: center;
            color: var(--text-secondary);
            font-size: 0.9rem;
            margin-top: 24px;
        }

        .footer-link a {
            color: var(--accent);
            font-weight: 600;
            text-decoration: none;
            transition: color 0.2s;
        }

        .footer-link a:hover {
            color: var(--accent-hover);
            text-decoration: underline;
        }

        /* ── Error Message ── */
        .error-msg {
            background: rgba(226, 55, 68, 0.12);
            border: 1px solid rgba(226, 55, 68, 0.25);
            border-radius: 10px;
            padding: 12px 16px;
            margin-bottom: 20px;
            color: #ff6b6b;
            font-size: 0.88rem;
            text-align: center;
        }

        /* ── Responsive ── */
        @media (max-width: 480px) {
            .card {
                padding: 32px 24px;
                border-radius: 20px;
            }

            .heading {
                font-size: 1.3rem;
            }

            .logo {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>

    <!-- Ken Burns Background -->
    <div class="bg-wrap">
        <img src="images/food_bg.jpg" alt="" aria-hidden="true">
    </div>
    <div class="bg-overlay"></div>

    <!-- Floating Food Emojis -->
    <span class="food-emoji" style="left:5%;font-size:28px;animation-duration:18s;animation-delay:0s;">&#127829;</span>
    <span class="food-emoji" style="left:12%;font-size:22px;animation-duration:22s;animation-delay:2s;">&#127828;</span>
    <span class="food-emoji" style="left:20%;font-size:36px;animation-duration:15s;animation-delay:5s;">&#127790;</span>
    <span class="food-emoji" style="left:28%;font-size:24px;animation-duration:20s;animation-delay:1s;">&#127836;</span>
    <span class="food-emoji" style="left:35%;font-size:42px;animation-duration:25s;animation-delay:8s;">&#127835;</span>
    <span class="food-emoji" style="left:42%;font-size:20px;animation-duration:14s;animation-delay:3s;">&#127858;</span>
    <span class="food-emoji" style="left:50%;font-size:32px;animation-duration:19s;animation-delay:6s;">&#129368;</span>
    <span class="food-emoji" style="left:58%;font-size:26px;animation-duration:23s;animation-delay:4s;">&#129473;</span>
    <span class="food-emoji" style="left:65%;font-size:48px;animation-duration:16s;animation-delay:9s;">&#127849;</span>
    <span class="food-emoji" style="left:72%;font-size:30px;animation-duration:21s;animation-delay:2s;">&#129367;</span>
    <span class="food-emoji" style="left:80%;font-size:22px;animation-duration:17s;animation-delay:7s;">&#127857;</span>
    <span class="food-emoji" style="left:88%;font-size:38px;animation-duration:24s;animation-delay:0s;">&#127791;</span>
    <span class="food-emoji" style="left:95%;font-size:26px;animation-duration:13s;animation-delay:5s;">&#127831;</span>
    <span class="food-emoji" style="left:8%;font-size:34px;animation-duration:20s;animation-delay:10s;">&#127856;</span>
    <span class="food-emoji" style="left:75%;font-size:40px;animation-duration:18s;animation-delay:12s;">&#129377;</span>

    <!-- Page Content -->
    <div class="page-wrapper">
        <div class="card">
            <div class="logo">FoodieExpress<span class="accent-dot">.</span></div>
            <h1 class="heading">Create your account</h1>
            <p class="subtext">Join FoodieExpress today</p>

            <%
                String error = request.getParameter("error");
                if (error != null && !error.isEmpty()) {
            %>
                <div class="error-msg"><%= error %></div>
            <%
                }
            %>

            <form action="SignUp" method="post" autocomplete="on">
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" placeholder="Enter your full name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="Enter your email" required>
                </div>

                <div class="form-group">
                    <label for="address">Address</label>
                    <textarea id="address" name="address" rows="2" placeholder="Enter your delivery address" required></textarea>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Create a password" required>
                </div>

                <div class="form-group">
                    <label for="role">Select Role</label>
                    <select id="role" name="role" required>
                        <option value="customer">Customer</option>
                        <option value="restaurant_Admin">Restaurant Admin</option>
                        <option value="deli_agent">Delivery Agent</option>
                        <option value="super_admin">Super Admin</option>
                    </select>
                </div>

                <button type="submit" class="btn-cta">Create Account</button>
            </form>

            <p class="footer-link">
                Already have an account? <a href="Login.jsp">Sign in</a>
            </p>
        </div>
    </div>

</body>
</html>

</body>
</html>
