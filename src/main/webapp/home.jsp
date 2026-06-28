<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Restaurant"%>

<%
List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodieExpress | Order Food Online</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<style>
:root {
	--primary: #FF4B2B;
	--primary-dark: #E03A1A;
	--primary-light: #FF8A3D;
	--secondary: #FFC107;
	--dark: #1F2937;
	--gray: #6B7280;
	--gray-light: #9CA3AF;
	--bg: #FFF9F5;
	--white: #FFFFFF;
	--success: #1BA672;
	--success-bg: #E7F8F1;
	--danger: #E23744;
	--danger-bg: #FDECEC;
	--border: #F0E5DC;
	--radius-sm: 10px;
	--radius-md: 18px;
	--radius-lg: 28px;
	--shadow-sm: 0 2px 10px rgba(31, 41, 55, .06);
	--shadow-md: 0 10px 30px rgba(31, 41, 55, .1);
	--shadow-lg: 0 20px 50px rgba(31, 41, 55, .16);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Inter', sans-serif;
	background: var(--bg);
	color: var(--dark);
	line-height: 1.6;
}

h1, h2, h3, h4 {
	font-family: 'Poppins', sans-serif;
}

a {
	text-decoration: none;
	color: inherit;
}

ul {
	list-style: none;
}

img {
	max-width: 100%;
	display: block;
}

.container {
	max-width: 1200px;
	margin: 0 auto;
	padding: 0 24px;
}

section {
	padding: 70px 0;
}

/* ===== NAVBAR ===== */
.navbar {
	position: sticky;
	top: 0;
	z-index: 1000;
	background: var(--white);
	box-shadow: var(--shadow-sm);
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
	color: var(--dark);
	display: flex;
	align-items: center;
	gap: 8px;
}

.logo i {
	color: var(--primary);
}

.logo span {
	color: var(--primary);
}

#nav-toggle {
	display: none;
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 30px;
}

.nav-links a {
	font-weight: 600;
	font-size: 15px;
	color: var(--dark);
	position: relative;
	padding: 6px 0;
	transition: color .2s;
}

.nav-links a:hover, .nav-links a.active {
	color: var(--primary);
}

.nav-links a.active::after {
	content: '';
	position: absolute;
	bottom: -4px;
	left: 0;
	width: 100%;
	height: 3px;
	background: var(--primary);
	border-radius: 2px;
}

.btn-login {
	padding: 9px 20px !important;
	border: 2px solid var(--primary) !important;
	border-radius: 50px !important;
	color: var(--primary) !important;
}

.btn-login:hover {
	background: var(--primary) !important;
	color: #fff !important;
}

.btn-signup {
	padding: 9px 20px !important;
	background: linear-gradient(135deg, var(--primary), var(--primary-light))
		!important;
	color: #fff !important;
	border-radius: 50px !important;
	box-shadow: 0 6px 16px rgba(255, 75, 43, .35);
}

.btn-signup:hover {
	transform: translateY(-2px);
	box-shadow: 0 10px 22px rgba(255, 75, 43, .45);
}

.cart-link {
	position: relative;
	display: flex;
	align-items: center;
	gap: 6px;
}

.cart-badge {
	position: absolute;
	top: -9px;
	right: -14px;
	background: var(--secondary);
	color: var(--dark);
	font-size: 11px;
	font-weight: 700;
	padding: 1px 6px;
	border-radius: 50px;
}

.hamburger {
	display: none;
	font-size: 22px;
	cursor: pointer;
	color: var(--dark);
}

/* ===== HERO ===== */
.hero {
	position: relative;
	background: linear-gradient(135deg, #FF4B2B 0%, #FF8A3D 55%, #FFB94D 100%);
	overflow: hidden;
	padding: 90px 0 110px;
}

.hero::before {
	content: '';
	position: absolute;
	width: 420px;
	height: 420px;
	background: rgba(255, 255, 255, .08);
	border-radius: 50%;
	top: -140px;
	right: -80px;
}

.hero::after {
	content: '';
	position: absolute;
	width: 280px;
	height: 280px;
	background: rgba(255, 255, 255, .07);
	border-radius: 50%;
	bottom: -120px;
	left: -60px;
}

.hero-content {
	position: relative;
	z-index: 2;
	max-width: 680px;
	color: #fff;
	text-align: left;
}

.hero-content h1 {
	font-size: 48px;
	font-weight: 800;
	line-height: 1.2;
	margin-bottom: 18px;
}

.hero-content h1 span {
	color: #1F2937;
	background: var(--secondary);
	padding: 0 10px;
	border-radius: 8px;
	display: inline-block;
	transform: rotate(-2deg);
}

.hero-content p {
	font-size: 17px;
	opacity: .95;
	margin-bottom: 34px;
	max-width: 520px;
}

.search-bar {
	display: flex;
	background: #fff;
	border-radius: 50px;
	padding: 8px;
	box-shadow: var(--shadow-lg);
	max-width: 560px;
}

.search-bar .field {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 10px 16px;
	flex: 1;
}

.search-bar .field i {
	color: var(--primary);
}

.search-bar input {
	border: none;
	outline: none;
	font-family: 'Inter';
	font-size: 14px;
	width: 100%;
	color: var(--dark);
}

.search-bar .divider {
	width: 1px;
	background: var(--border);
	margin: 6px 0;
}

.search-bar button {
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	color: #fff;
	border: none;
	border-radius: 50px;
	padding: 0 28px;
	font-weight: 700;
	font-size: 14px;
	cursor: pointer;
	display: flex;
	align-items: center;
	gap: 8px;
	transition: .2s;
}

.search-bar button:hover {
	transform: translateY(-1px);
	box-shadow: 0 8px 18px rgba(0, 0, 0, .25);
}

.hero-floats {
	position: absolute;
	right: 60px;
	top: 50%;
	transform: translateY(-50%);
	display: flex;
	gap: 18px;
	z-index: 1;
}

.float-emoji {
	width: 78px;
	height: 78px;
	background: rgba(255, 255, 255, .18);
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 34px;
	backdrop-filter: blur(4px);
	animation: floaty 4s ease-in-out infinite;
}

.float-emoji:nth-child(2) {
	animation-delay: .6s;
	margin-top: 50px;
}

.float-emoji:nth-child(3) {
	animation-delay: 1.2s;
	margin-top: -30px;
}

@
keyframes floaty { 0%,100%{
	transform: translateY(0);
}

50








%
{
transform








:








translateY






(








-18px








)






;
}
}

/* ===== STATS STRIP ===== */
.stats-strip {
	background: #fff;
	margin-top: -46px;
	position: relative;
	z-index: 3;
	border-radius: var(--radius-lg);
	max-width: 1100px;
	margin-left: auto;
	margin-right: auto;
	box-shadow: var(--shadow-lg);
	display: flex;
	justify-content: space-around;
	padding: 26px 20px;
	flex-wrap: wrap;
}

.stat-item {
	text-align: center;
	padding: 10px 18px;
}

.stat-item h3 {
	font-size: 26px;
	color: var(--primary);
	font-weight: 800;
}

.stat-item p {
	font-size: 13px;
	color: var(--gray);
	font-weight: 600;
}

/* ===== SECTION HEADING ===== */
.section-head {
	display: flex;
	align-items: flex-end;
	justify-content: space-between;
	margin-bottom: 38px;
	flex-wrap: wrap;
	gap: 14px;
}

.section-head .eyebrow {
	color: var(--primary);
	font-weight: 700;
	font-size: 13px;
	letter-spacing: 1px;
	text-transform: uppercase;
	margin-bottom: 8px;
	display: block;
}

.section-head h2 {
	font-size: 30px;
	font-weight: 800;
}

.section-head p {
	color: var(--gray);
	margin-top: 6px;
	font-size: 14px;
}

.view-all {
	font-weight: 700;
	color: var(--primary);
	font-size: 14px;
	display: flex;
	align-items: center;
	gap: 6px;
}

/* ===== CUISINES ===== */
.cuisine-row {
	display: flex;
	gap: 20px;
	overflow-x: auto;
	padding-bottom: 10px;
}

.cuisine-chip {
	flex: 0 0 auto;
	width: 140px;
	background: #fff;
	border-radius: var(--radius-md);
	text-align: center;
	padding: 22px 14px;
	box-shadow: var(--shadow-sm);
	border: 1px solid var(--border);
	transition: .25s;
	cursor: pointer;
}

.cuisine-chip:hover {
	transform: translateY(-6px);
	box-shadow: var(--shadow-md);
	border-color: var(--primary-light);
}

.cuisine-chip .emoji {
	font-size: 36px;
	margin-bottom: 10px;
}

.cuisine-chip span {
	font-weight: 700;
	font-size: 14px;
}

/* ===== RESTAURANT CARDS ===== */
.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
	gap: 26px;
}

.restaurant-card {
	background: #fff;
	border-radius: var(--radius-md);
	overflow: hidden;
	box-shadow: var(--shadow-sm);
	transition: .3s;
	border: 1px solid var(--border);
}

.restaurant-card:hover {
	transform: translateY(-8px);
	box-shadow: var(--shadow-lg);
}

.card-img-wrap {
	position: relative;
	height: 170px;
	overflow: hidden;
}

.card-img-wrap img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: .4s;
}

.restaurant-card:hover .card-img-wrap img {
	transform: scale(1.08);
}

.status-badge {
	position: absolute;
	top: 13px;
	left: 13px;
	padding: 5px 12px;
	border-radius: 50px;
	font-size: 11.5px;
	font-weight: 700;
	display: flex;
	align-items: center;
	gap: 5px;
}

.status-badge.open {
	background: var(--success-bg);
	color: var(--success);
}

.status-badge.closed {
	background: var(--danger-bg);
	color: var(--danger);
}

.status-badge::before {
	content: '';
	width: 7px;
	height: 7px;
	border-radius: 50%;
	background: currentColor;
}

.rating-badge {
	position: absolute;
	top: 13px;
	right: 13px;
	background: rgba(0, 0, 0, .72);
	color: #fff;
	padding: 4px 10px;
	border-radius: 50px;
	font-size: 12.5px;
	font-weight: 700;
	display: flex;
	align-items: center;
	gap: 4px;
}

.rating-badge i {
	color: var(--secondary);
}

.card-body {
	padding: 18px;
}

.card-body h3 {
	font-size: 18px;
	margin-bottom: 5px;
}

.cuisine-tag {
	color: var(--gray);
	font-size: 13px;
	margin-bottom: 10px;
}

.card-meta {
	display: flex;
	align-items: center;
	justify-content: space-between;
	font-size: 12.5px;
	color: var(--gray);
	margin-bottom: 16px;
}

.card-meta span {
	display: flex;
	align-items: center;
	gap: 5px;
}

.delivery-pill {
	display: inline-flex;
	align-items: center;
	gap: 5px;
	background: #FFF3EC;
	color: var(--primary-dark);
	padding: 4px 10px;
	border-radius: 50px;
	font-weight: 700;
	font-size: 12px;
}

.btn-view-menu {
	display: block;
	text-align: center;
	width: 100%;
	padding: 11px;
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	color: #fff;
	border-radius: 50px;
	font-weight: 700;
	font-size: 14px;
	transition: .25s;
	border: none;
	cursor: pointer;
}

.btn-view-menu:hover {
	box-shadow: 0 8px 20px rgba(255, 75, 43, .4);
	transform: translateY(-2px);
}

/* ===== HOW IT WORKS ===== */
.how-grid {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 26px;
}

.how-card {
	text-align: center;
	padding: 30px 18px;
}

.how-icon {
	width: 74px;
	height: 74px;
	border-radius: 50%;
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0 auto 18px;
	color: #fff;
	font-size: 28px;
	box-shadow: 0 10px 22px rgba(255, 75, 43, .3);
}

.how-card h4 {
	font-size: 17px;
	margin-bottom: 8px;
}

.how-card p {
	font-size: 13.5px;
	color: var(--gray);
}

/* ===== CTA BANNER ===== */
.cta-banner {
	background: var(--dark);
	border-radius: var(--radius-lg);
	padding: 55px 50px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 24px;
	color: #fff;
	position: relative;
	overflow: hidden;
}

.cta-banner::after {
	content: '🍔🍕🍣';
	position: absolute;
	right: 30px;
	bottom: -10px;
	font-size: 70px;
	opacity: .12;
}

.cta-banner h2 {
	font-size: 28px;
	margin-bottom: 10px;
}

.cta-banner p {
	color: #D1D5DB;
	font-size: 14.5px;
	max-width: 420px;
}

.cta-banner .btn-signup {
	padding: 14px 30px !important;
	font-size: 15px;
	display: inline-block;
}

/* ===== FOOTER ===== */
.footer {
	background: var(--dark);
	color: #fff;
	padding: 55px 0 20px;
	margin-top: 30px;
}

.footer-grid {
	display: grid;
	grid-template-columns: 2fr 1fr 1fr 1fr;
	gap: 40px;
	padding-bottom: 30px;
	border-bottom: 1px solid rgba(255, 255, 255, .1);
}

.footer h4 {
	font-size: 16px;
	margin-bottom: 16px;
}

.footer-about p {
	color: #D1D5DB;
	font-size: 14px;
	margin-top: 10px;
}

.footer ul li {
	margin-bottom: 10px;
}

.footer ul li a {
	color: #D1D5DB;
	font-size: 14px;
	transition: .2s;
}

.footer ul li a:hover {
	color: var(--secondary);
}

.footer-logo {
	font-family: 'Poppins';
	font-size: 22px;
	font-weight: 800;
	display: flex;
	align-items: center;
	gap: 8px;
}

.footer-logo i {
	color: var(--primary-light);
}

.social-icons {
	display: flex;
	gap: 12px;
	margin-top: 18px;
}

.social-icons a {
	width: 36px;
	height: 36px;
	border-radius: 50%;
	background: rgba(255, 255, 255, .1);
	display: flex;
	align-items: center;
	justify-content: center;
	transition: .2s;
}

.social-icons a:hover {
	background: var(--primary);
	transform: translateY(-3px);
}

.footer-bottom {
	text-align: center;
	padding-top: 20px;
	font-size: 13px;
	color: #9CA3AF;
}

@media ( max-width :900px) {
	.how-grid {
		grid-template-columns: repeat(2, 1fr);
	}
	.footer-grid {
		grid-template-columns: 1fr 1fr;
	}
	.hero-floats {
		display: none;
	}
}

@media ( max-width :768px) {
	.nav-links {
		position: fixed;
		top: 64px;
		left: 0;
		right: 0;
		background: #fff;
		flex-direction: column;
		align-items: flex-start;
		padding: 20px 24px;
		gap: 18px;
		box-shadow: var(--shadow-md);
		transform: translateY(-150%);
		opacity: 0;
		transition: .3s;
		z-index: 999;
	}
	#nav-toggle:checked ~ .nav-links {
		transform: translateY(0);
		opacity: 1;
	}
	.hamburger {
		display: block;
	}
	.hero-content h1 {
		font-size: 32px;
	}
	.search-bar {
		flex-direction: column;
		border-radius: 20px;
	}
	.search-bar .divider {
		display: none;
	}
	.search-bar button {
		margin-top: 8px;
		justify-content: center;
		padding: 12px;
	}
	.stats-strip {
		margin-top: 20px;
	}
	.how-grid {
		grid-template-columns: 1fr;
	}
	.footer-grid {
		grid-template-columns: 1fr;
	}
	.cta-banner {
		padding: 36px 24px;
	}
}

.cuisine-chip {
	width: 160px;
	padding: 15px;
	text-align: center;
}

.cuisine-img {
	width: 100%;
	height: 130px;
	object-fit: cover;
	border-radius: 10px;
	margin-bottom: 10px;
}

.cuisine-chip span {
	display: block;
	font-size: 16px;
	font-weight: 600;
}
</style>
</head>
<body>

	<!-- ===== NAVBAR ===== -->
	<nav class="navbar">
		<div class="nav-container">
			<a href="home" class="logo"><i class="fa-solid fa-utensils"></i>Foodie<span>Express</span></a>
			<input type="checkbox" id="nav-toggle">
			<ul class="nav-links">
				<li><a href="home" class="active">Home</a></li>
				<li><a href=RestaurantServlet>Restaurants</a></li>
				<li><a href="OrderHistoryServlet">Orders</a></li>
				<li><a href="Profile.html">Profile</a></li>
				<li><a href="Cart.jsp" class="cart-link"><i
						class="fa-solid fa-cart-shopping"></i> Cart<span
						class="cart-badge">3</span></a></li>
				<li><a href=Login.html class="btn-login">Login</a></li>
				<li><a href="Signup.html" class="btn-signup">Sign Up</a></li>
			</ul>
			
			<label for="nav-toggle" class="hamburger"><i
				class="fa-solid fa-bars"></i></label>
		</div>
	</nav>

	<!-- ===== HERO ===== -->
	<header class="hero">
		<div class="container">
			<div class="hero-content">
				<h1>
					Craving something good? <span>We deliver.</span>
				</h1>
				<p>Order from your favorite local restaurants and get fresh, hot
					food delivered straight to your doorstep in minutes.</p>
				<form class="search-bar">
					<div class="field">
						<i class="fa-solid fa-location-dot"></i> <input type="text"
							placeholder="Delivery address, e.g. Koramangala, Bengaluru">
					</div>
					<div class="divider"></div>
					<div class="field">
						<i class="fa-solid fa-magnifying-glass"></i> <input type="text"
							placeholder="Search restaurant or dish">
					</div>
					<button type="submit">
						<i class="fa-solid fa-magnifying-glass"></i> Find Food
					</button>
				</form>
			</div>
			<div class="hero-floats">
				<div class="float-emoji">🍕</div>
				<div class="float-emoji">🍔</div>
				<div class="float-emoji">🍜</div>
			</div>
		</div>
	</header>

	<div class="container">
		<div class="stats-strip">
			<div class="stat-item">
				<h3>500+</h3>
				<p>Partner Restaurants</p>
			</div>
			<div class="stat-item">
				<h3>50K+</h3>
				<p>Happy Customers</p>
			</div>
			<div class="stat-item">
				<h3>30 min</h3>
				<p>Avg. Delivery Time</p>
			</div>
			<div class="stat-item">
				<h3>4.6 ★</h3>
				<p>Average Rating</p>
			</div>
		</div>
	</div>

	<!-- ===== CUISINES ===== -->
	<section class="container">
		<div class="section-head">
			<div>
				<span class="eyebrow">Browse by craving</span>
				<h2>What's on your mind?</h2>
			</div>
		</div>
		<div class="cuisine-row">
			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/Chicken_biryani.jpg"
					class="cuisine-img" alt="Pizza"> <span>Chicken Biryani</span>
			</div>

			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/egg_biryani.jpg"
					class="cuisine-img" alt="Burger"> <span>Egg Biryani</span>
			</div>

			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/shawarma.png"
					class="cuisine-img" alt="Biryani"> <span>Shawarma</span>
			</div>

			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/veg_thali.png"
					class="cuisine-img" alt="North Indian"> <span>Veg
					Thali</span>
			</div>
			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/lababdar.jpg"
					class="cuisine-img" alt="Butter Chicken"> <span>Butter
					Chicken</span>
			</div>

			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/butter_naan.jpg"
					class="cuisine-img" alt="Butter Naan"> <span>Butter
					Naan</span>
			</div>

			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/curd_rice.jpg"
					class="cuisine-img" alt="Curd Rice"> <span>Curd Rice</span>
			</div>

			<div class="cuisine-chip">
				<img src="<%=request.getContextPath()%>/images/fish_biryani.jpg"
					class="cuisine-img" alt="Fish Biryani"> <span>Fish
					Biryani</span>
			</div>
		</div>
	</section>

	<!-- ===== FEATURED RESTAURANTS ===== -->
	<section class="container">
		<div class="section-head">
			<div>
				<span class="eyebrow">Handpicked for you</span>
				<h2>Featured Restaurants</h2>
				<p>Top-rated places delivering near you right now</p>
			</div>
			<a href="RestaurantServlet" class="view-all">View All <i
				class="fa-solid fa-arrow-right"></i></a>
		</div>
		<div class="restaurant-grid">

			<%
			if (allRestaurants != null) {
				for (Restaurant r : allRestaurants) {
			%>

			<div class="restaurant-card">

				<div class="card-img-wrap">

					<img src="<%=r.getImagepath()%>" alt="<%=r.getName()%>">

					<%
					if (r.isActive()) {
					%>

					<span class="status-badge open">Open</span>

					<%
					} else {
					%>

					<span class="status-badge closed">Closed</span>

					<%
					}
					%>

					<span class="rating-badge"> <i class="fa-solid fa-star"></i>
						<%=r.getRating()%>
					</span>

				</div>

				<div class="card-body">

					<h3><%=r.getName()%></h3>

					<p class="cuisine-tag">
						<%=r.getCulsinetype()%>
					</p>

					<div class="card-meta">

						<span class="delivery-pill"> <i class="fa-solid fa-bolt"></i>
							<%=r.getDeliveryTime()%> mins
						</span> <span> <i class="fa-solid fa-location-dot"></i> <%=r.getAddress()%>
						</span>

					</div>

					<a href="MenuServlet?restaurantId=<%=r.getRestaurantId()%>"
						class="btn-view-menu"> View Menu </a>

				</div>

			</div>

			<%
			}
			} else {
			%>

			<h2>No Restaurants Available</h2>

			<%
			}
			%>

		</div>
	</section>

	<!-- ===== CTA BANNER ===== -->
	<section class="container">
		<div class="cta-banner">
			<div>
				<h2>Hungry already?</h2>
				<p>Create a free account in seconds and unlock exclusive deals
					on your first order.</p>
			</div>
			<a href="Signup.html" class="btn-signup">Sign Up Now <i
				class="fa-solid fa-arrow-right"></i></a>
		</div>
	</section>

	<!-- ===== FOOTER ===== -->
	<footer class="footer">
		<div class="container">
			<div class="footer-grid">
				<div class="footer-about">
					<div class="footer-logo">
						<i class="fa-solid fa-utensils"></i> FoodieExpress
					</div>
					<p>Your favorite food, delivered fast. Discover the best
						restaurants in your city, all in one place.</p>
					<div class="social-icons">
						<a href="#"><i class="fa-brands fa-facebook-f"></i></a> <a
							href="#"><i class="fa-brands fa-instagram"></i></a> <a href="#"><i
							class="fa-brands fa-twitter"></i></a> <a href="#"><i
							class="fa-brands fa-linkedin-in"></i></a>
					</div>
				</div>
				<div>
					<h4>Company</h4>
					<ul>
						<li><a href="#">About Us</a></li>
						<li><a href="#">Careers</a></li>
						<li><a href="#">Partner With Us</a></li>
					</ul>
				</div>
				<div>
					<h4>For Customers</h4>
					<ul>
						<li><a href="restaurants.html">Restaurants</a></li>
						<li><a href="orders.html">My Orders</a></li>
						<li><a href="cart.html">My Cart</a></li>
					</ul>
				</div>
				<div>
					<h4>Get Help</h4>
					<ul>
						<li><a href="#">Contact Us</a></li>
						<li><a href="#">FAQs</a></li>
						<li><a href="#">Terms & Privacy</a></li>
					</ul>
				</div>
			</div>
			<p class="footer-bottom">© 2026 FoodieExpress. All rights
				reserved. Built as a Java Full Stack Project.</p>
		</div>
	</footer>

</body>
</html>
