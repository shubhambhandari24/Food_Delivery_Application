<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Confirmed | FoodieExpress</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<style>
:root {
	--primary: #FF4B2B;
	--primary-hover: #FFE5E0;
	--dark: #121214;
	--panel-bg: rgba(30, 30, 38, 0.95);
	--bg: #1A1A22;
	--white: #FFFFFF;
	--gray: #A0A5B5;
	--border: rgba(240, 229, 220, 0.08);
	--radius-md: 18px;
	--shadow-lg: 0 20px 50px rgba(0, 0, 0, 0.5);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Inter', sans-serif;
	background: var(--bg);
	color: var(--white);
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

/* NAVBAR */
.navbar {
	width: 100%;
	background: #1E1E26;
	border-bottom: 1px solid var(--border);
	position: fixed;
	top: 0;
	left: 0;
	z-index: 1000;
}

.nav-container {
	max-width: 1200px;
	margin: 0 auto;
	padding: 14px 24px;
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.logo {
	font-family: 'Poppins';
	font-size: 24px;
	font-weight: 800;
	color: var(--white);
	display: flex;
	align-items: center;
	gap: 8px;
	text-decoration: none;
}

.logo span {
	color: var(--primary);
}

/* NAV LINKS / HISTORY BUTTON FORM */
.nav-links {
	display: flex;
	align-items: center;
}

.btn-history {
	padding: 9px 24px;
	background: transparent;
	border: 1.5px solid var(--primary);
	color: var(--primary);
	border-radius: 50px;
	font-family: 'Inter', sans-serif;
	font-weight: 600;
	font-size: 14px;
	cursor: pointer;
	transition: all 0.2s ease;
}

.btn-history:hover {
	background: var(--primary);
	color: var(--white);
}

/* MAIN CONTENT AREA */
.success-container {
	flex: 1;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 100px 24px 40px; /* Top padding accommodates fixed navbar */
}

/* SUCCESS CARD PANEL */
.success-card {
	background: var(--panel-bg);
	border-radius: var(--radius-md);
	border: 1px solid var(--border);
	box-shadow: var(--shadow-lg);
	width: 100%;
	max-width: 760px;
	padding: 60px 40px;
	text-align: center;
}

/* CHECKMARK ICON wrapper */
.icon-wrapper {
	width: 72px;
	height: 72px;
	background: var(--primary);
	color: var(--white);
	border-radius: 50%;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	font-size: 32px;
	margin-bottom: 24px;
	box-shadow: 0 8px 24px rgba(255, 75, 43, 0.3);
}

.success-card h1 {
	font-family: 'Poppins';
	font-size: 36px;
	font-weight: 700;
	margin-bottom: 12px;
	letter-spacing: -0.5px;
}

.success-card p {
	color: var(--gray);
	font-size: 16px;
	margin-bottom: 32px;
}

/* BUTTONS */
.btn-home {
	display: inline-block;
	padding: 14px 36px;
	background: #FFF0ED;
	color: #FF4B2B;
	border: none;
	border-radius: 50px;
	font-weight: 700;
	font-size: 15px;
	cursor: pointer;
	text-decoration: none;
	transition: background 0.2s, transform 0.2s;
}

.btn-home:hover {
	background: var(--primary-hover);
	transform: translateY(-1px);
}

/* FOOTER */
.footer {
	background: #121214;
	padding: 24px 0;
	text-align: center;
	border-top: 1px solid var(--border);
}

.footer-bottom {
	font-size: 13px;
	color: rgba(160, 165, 181, 0.4);
}
</style>
</head>
<body>

	<nav class="navbar">
		<div class="nav-container">
			<a href="home.html" class="logo"><i class="fa-solid fa-utensils"></i>Foodie<span>Express</span></a>
			
			<div class="nav-links">
				<form action="OrderHistoryServlet" method="get" style="margin: 0; padding: 0;">
					<button type="submit" class="btn-history">
						<i class="fa-solid fa-clock-rotate-left" style="margin-right: 6px;"></i>History
					</button>
				</form>
			</div>
		</div>
	</nav>

	<div class="success-container">
		<main class="success-card">
			<div class="icon-wrapper">
				<i class="fa-solid fa-check"></i>
			</div>
			
			<h1>Order Confirmed!</h1>
			<p>Your order has been placed successfully.</p>
			
			<a href="home.html" class="btn-home">Back to Home</a>
		</main>
	</div>

	<footer class="footer">
		<p class="footer-bottom">© 2026 FoodieExpress. All rights reserved. Built as a Java Full Stack Project.</p>
	</footer>

</body>
</html>