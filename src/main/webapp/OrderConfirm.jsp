<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Confirmed | FoodieExpress</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

/* ================= ORANGE LIGHT THEME ================= */
:root {
	--primary: #FF4B2B;
	--primary-light: #FF8A3D;
	--bg: #FFF7F3;
	--panel-bg: #ffffff;
	--text: #111;
	--gray: #666;
	--border: rgba(255, 75, 43, 0.15);
	--radius-md: 18px;
	--shadow: 0 12px 30px rgba(255, 75, 43, 0.12);
}

/* ================= BASE ================= */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Inter', sans-serif;
	background: linear-gradient(135deg, #FFF7F3, #FFFFFF);
	color: var(--text);
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

/* ================= NAVBAR ================= */
.navbar {
	width: 100%;
	background: #ffffff;
	border-bottom: 2px solid rgba(255, 75, 43, 0.12);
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
	display: flex;
	gap: 8px;
	color: #111;
	text-decoration: none;
}

.logo span {
	color: var(--primary);
}

.nav-links {
	display: flex;
	align-items: center;
}

.btn-history {
	padding: 9px 22px;
	background: transparent;
	border: 1.5px solid var(--primary);
	color: var(--primary);
	border-radius: 50px;
	font-weight: 600;
	cursor: pointer;
	transition: 0.2s;
}

.btn-history:hover {
	background: var(--primary);
	color: #fff;
}

/* ================= MAIN ================= */
.success-container {
	flex: 1;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 120px 24px 40px;
}

/* ================= CARD ================= */
.success-card {
	background: var(--panel-bg);
	border-radius: var(--radius-md);
	border: 1px solid var(--border);
	box-shadow: var(--shadow);
	width: 100%;
	max-width: 760px;
	padding: 60px 40px;
	text-align: center;
}

/* ================= ICON ================= */
.icon-wrapper {
	width: 80px;
	height: 80px;
	background: linear-gradient(90deg, #FF4B2B, #FF8A3D);
	color: #fff;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 34px;
	margin: 0 auto 25px;
	box-shadow: 0 10px 25px rgba(255, 75, 43, 0.25);
}

/* ================= TEXT ================= */
.success-card h1 {
	font-family: 'Poppins';
	font-size: 34px;
	font-weight: 800;
	margin-bottom: 12px;
}

.success-card p {
	color: var(--gray);
	font-size: 16px;
	margin-bottom: 30px;
}

/* ================= BUTTON ================= */
.btn-home {
	display: inline-block;
	padding: 14px 34px;
	background: linear-gradient(90deg, #FF4B2B, #FF8A3D);
	color: #fff;
	border-radius: 50px;
	font-weight: 700;
	text-decoration: none;
	transition: 0.2s;
	box-shadow: 0 8px 20px rgba(255, 75, 43, 0.2);
}

.btn-home:hover {
	transform: translateY(-2px);
	box-shadow: 0 12px 30px rgba(255, 75, 43, 0.3);
}

/* ================= FOOTER ================= */
.footer {
	background: #fff;
	padding: 22px;
	text-align: center;
	border-top: 1px solid #eee;
	font-size: 13px;
	color: #777;
}
</style>
</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar">
		<div class="nav-container">
			<a href="home.jsp" class="logo"> <i class="fa-solid fa-utensils"></i>Foodie<span>Express</span>
			</a>

			<div class="nav-links">
				<form action="OrderHistoryServlet" method="get">
					<button type="submit" class="btn-history">
						<i class="fa-solid fa-clock-rotate-left"></i> History
					</button>
				</form>
			</div>
		</div>
	</nav>

	<!-- SUCCESS SECTION -->
	<div class="success-container">

		<div class="success-card">

			<div class="icon-wrapper">
				<i class="fa-solid fa-check"></i>
			</div>

			<h1>Order Confirmed!</h1>
			<p>Your delicious order has been placed successfully 🎉</p>

			<a href="home.html" class="btn-home">Back to Home</a>

		</div>

	</div>

	<!-- FOOTER -->
	<footer class="footer"> © 2026 FoodieExpress. Built with Java
		Full Stack Project </footer>

</body>
</html>