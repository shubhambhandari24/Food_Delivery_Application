<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tap.model.Menu"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Spice Villa - Menu | FoodieExpress</title>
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

/* NAVBAR */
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

/* BREADCRUMB */
.breadcrumb {
	padding: 16px 0;
	font-size: 13px;
	color: var(--gray);
}

.breadcrumb a {
	color: var(--gray);
}

.breadcrumb a:hover {
	color: var(--primary);
}

.breadcrumb .sep {
	margin: 0 8px;
}

.breadcrumb .current {
	color: var(--primary-dark);
	font-weight: 600;
}

/* RESTAURANT BANNER */
.resto-banner {
	background: linear-gradient(135deg, #FF4B2B, #FF8A3D);
	border-radius: var(--radius-lg);
	padding: 32px 34px;
	color: #fff;
	display: flex;
	gap: 24px;
	align-items: center;
	margin-bottom: 36px;
	flex-wrap: wrap;
	position: relative;
	overflow: hidden;
}

.resto-banner::after {
	content: '';
	position: absolute;
	width: 220px;
	height: 220px;
	background: rgba(255, 255, 255, .08);
	border-radius: 50%;
	right: -60px;
	top: -80px;
}

.resto-banner img {
	width: 108px;
	height: 108px;
	border-radius: 18px;
	object-fit: cover;
	border: 3px solid rgba(255, 255, 255, .5);
	position: relative;
	z-index: 2;
}

.resto-info {
	position: relative;
	z-index: 2;
	flex: 1;
	min-width: 230px;
}

.resto-info h1 {
	font-size: 28px;
	font-weight: 800;
	margin-bottom: 6px;
}

.resto-info .cuisine {
	opacity: .95;
	font-size: 14px;
	margin-bottom: 14px;
}

.resto-tags {
	display: flex;
	gap: 12px;
	flex-wrap: wrap;
}

.resto-tag {
	background: rgba(255, 255, 255, .2);
	backdrop-filter: blur(4px);
	padding: 6px 14px;
	border-radius: 50px;
	font-size: 13px;
	font-weight: 600;
	display: flex;
	align-items: center;
	gap: 6px;
}

.resto-tag i {
	color: var(--secondary);
}

.resto-status {
	position: relative;
	z-index: 2;
}

.status-badge-lg {
	padding: 8px 18px;
	border-radius: 50px;
	font-weight: 700;
	font-size: 13.5px;
	display: flex;
	align-items: center;
	gap: 7px;
	background: rgba(255, 255, 255, .95);
}

.status-badge-lg.open {
	color: var(--success);
}

.status-badge-lg::before {
	content: '';
	width: 8px;
	height: 8px;
	border-radius: 50%;
	background: currentColor;
}

/* CATEGORY TABS */
.category-tabs {
	display: flex;
	gap: 12px;
	overflow-x: auto;
	margin-bottom: 30px;
	padding-bottom: 6px;
}

.cat-tab {
	flex: 0 0 auto;
	padding: 10px 22px;
	border-radius: 50px;
	background: #fff;
	border: 1.5px solid var(--border);
	font-weight: 600;
	font-size: 14px;
	cursor: pointer;
	transition: .2s;
}

.cat-tab:hover {
	border-color: var(--primary-light);
}

.cat-tab.active {
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	color: #fff;
	border-color: transparent;
	box-shadow: 0 6px 16px rgba(255, 75, 43, .3);
}

/* MENU LAYOUT */
.menu-layout {
	display: grid;
	grid-template-columns: 1fr 340px;
	gap: 30px;
	padding-bottom: 70px;
	align-items: start;
}

.menu-section h2 {
	font-size: 20px;
	margin: 30px 0 18px;
	padding-bottom: 10px;
	border-bottom: 2px dashed var(--border);
}

.menu-section h2:first-child {
	margin-top: 0;
}

.menu-item {
	background: #fff;
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-sm);
	border: 1px solid var(--border);
	display: flex;
	gap: 16px;
	padding: 16px;
	margin-bottom: 16px;
	transition: .25s;
}

.menu-item:hover {
	box-shadow: var(--shadow-md);
	transform: translateY(-3px);
}

.menu-item img {
	width: 108px;
	height: 108px;
	border-radius: 14px;
	object-fit: cover;
	flex-shrink: 0;
}

.menu-item-info {
	flex: 1;
	display: flex;
	flex-direction: column;
}

.item-top {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 8px;
}

.menu-item-info h3 {
	font-size: 16.5px;
	margin-bottom: 6px;
}

.item-category {
	display: inline-block;
	font-size: 11.5px;
	color: var(--primary-dark);
	background: #FFF3EC;
	padding: 2px 10px;
	border-radius: 50px;
	font-weight: 700;
	margin-bottom: 8px;
	width: fit-content;
}

.item-price {
	font-size: 16px;
	font-weight: 800;
	color: var(--dark);
}

.avail-badge {
	font-size: 11.5px;
	font-weight: 700;
	padding: 3px 10px;
	border-radius: 50px;
	display: inline-flex;
	align-items: center;
	gap: 5px;
	width: fit-content;
}

.avail-badge.yes {
	background: var(--success-bg);
	color: var(--success);
}

.avail-badge.no {
	background: var(--danger-bg);
	color: var(--danger);
}

.item-bottom {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: auto;
	padding-top: 10px;
}

.btn-add {
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	color: #fff;
	border: none;
	padding: 9px 20px;
	border-radius: 50px;
	font-weight: 700;
	font-size: 13.5px;
	cursor: pointer;
	transition: .2s;
	display: flex;
	align-items: center;
	gap: 7px;
}

.btn-add:hover {
	box-shadow: 0 8px 18px rgba(255, 75, 43, .4);
	transform: translateY(-2px);
}

.btn-add:disabled {
	background: var(--gray-light);
	cursor: not-allowed;
	box-shadow: none;
	transform: none;
}

/* CART SIDEBAR */
.cart-sidebar {
	background: #fff;
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	padding: 24px;
	position: sticky;
	top: 90px;
}

.cart-sidebar h3 {
	font-size: 17px;
	margin-bottom: 18px;
	display: flex;
	align-items: center;
	gap: 8px;
}

.cart-sidebar h3 i {
	color: var(--primary);
}

.mini-cart-item {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 10px 0;
	border-bottom: 1px solid var(--border);
	font-size: 13.5px;
}

.mini-cart-item .name {
	font-weight: 600;
}

.mini-cart-item .qty {
	color: var(--gray);
	font-size: 12.5px;
}

.mini-cart-total {
	display: flex;
	justify-content: space-between;
	font-weight: 800;
	font-size: 16px;
	margin: 18px 0;
}

.btn-checkout-mini {
	display: block;
	text-align: center;
	width: 100%;
	padding: 13px;
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	color: #fff;
	border-radius: 50px;
	font-weight: 700;
	font-size: 14.5px;
}

.btn-checkout-mini:hover {
	box-shadow: 0 8px 20px rgba(255, 75, 43, .4);
}

.empty-mini {
	text-align: center;
	color: var(--gray);
	font-size: 13.5px;
	padding: 20px 0;
}

/* FOOTER */
.footer {
	background: var(--dark);
	color: #fff;
	padding: 40px 0 20px;
	text-align: center;
}

.footer-bottom {
	font-size: 13px;
	color: #9CA3AF;
}

@media ( max-width :900px) {
	.menu-layout {
		grid-template-columns: 1fr;
	}
	.cart-sidebar {
		position: static;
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
	.resto-banner {
		flex-direction: column;
		text-align: center;
	}
	.resto-tags {
		justify-content: center;
	}
	.menu-item {
		flex-direction: column;
	}
	.menu-item img {
		width: 100%;
		height: 140px;
	}
}
</style>
</head>
<body>

	<!-- NAVBAR -->
	<nav class="navbar">
		<div class="nav-container">
			<a href="home.html" class="logo"><i class="fa-solid fa-utensils"></i>Foodie<span>Express</span></a>
			<input type="checkbox" id="nav-toggle">
			<ul class="nav-links">
				<li><a href="home.html">Home</a></li>
				<li><a href="restaurants.html" class="active">Restaurants</a></li>
				<li><a href="orders.html">Orders</a></li>
				<li><a href="profile.html">Profile</a></li>
				<li><a href="cart.html" class="cart-link"><i
						class="fa-solid fa-cart-shopping"></i> Cart<span
						class="cart-badge">3</span></a></li>
				<li><a href="login.html" class="btn-login">Login</a></li>
				<li><a href="signup.html" class="btn-signup">Sign Up</a></li>
			</ul>
			<label for="nav-toggle" class="hamburger"><i
				class="fa-solid fa-bars"></i></label>
		</div>
	</nav>

	<div class="container">
		<p class="breadcrumb">
			<a href="home.html">Home</a><span class="sep">/</span><a
				href="restaurants.html">Restaurants</a><span class="sep">/</span><span
				class="current">Spice Villa</span>
		</p>

		<!-- RESTAURANT BANNER -->
		<div class="resto-banner">
			<img
				src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=300&q=80"
				alt="Spice Villa">
			<div class="resto-info">
				<h1>Spice Villa</h1>
				<p class="cuisine">North Indian, Mughlai</p>
				<div class="resto-tags">
					<span class="resto-tag"><i class="fa-solid fa-star"></i> 4.5
						Rating</span> <span class="resto-tag"><i class="fa-solid fa-bolt"></i>
						25 mins delivery</span> <span class="resto-tag"><i
						class="fa-solid fa-location-dot"></i> Indiranagar, Bengaluru</span>
				</div>
			</div>
			<div class="resto-status">
				<span class="status-badge-lg open"><i
					class="fa-solid fa-circle-check"></i> Open Now</span>
			</div>
		</div>

		<!-- CATEGORY TABS -->
		<div class="category-tabs">
			<div class="cat-tab active">All</div>
			<div class="cat-tab">Starters</div>
			<div class="cat-tab">Main Course</div>
			<div class="cat-tab">Breads</div>
			<div class="cat-tab">Desserts</div>
			<div class="cat-tab">Beverages</div>
		</div>

		<div class="menu-layout">
			<!-- MENU ITEMS -->
			<div class="menu-section">

				<h2>Starters</h2>
				<%
				List<Menu> allMenus = (List<Menu>) request.getAttribute("allMenus");
				for (Menu menu : allMenus) {
				%>
				<div class="menu-item">
					<img src="<%=request.getContextPath()%>/<%=menu.getImagepath()%>"
						alt="<%=menu.getItemName()%>">
					<div class="menu-item-info">
						<div class="item-top">
							<div>
								<h3><%=menu.getItemName()%></h3>
								<span class="item-category"><%=menu.getCategory()%></span>
							</div>
							<span class="avail-badge yes"><i class="fa-solid fa-check"></i><%=menu.getIsAvailable()%></span>
						</div>
						<div class="item-bottom">
							<span class="item-price">₹<%=menu.getPrice()%></span>
							<form action=CartServlet>
								<input type="hidden" name="menuId" value=<%=menu.getMenuId()%>>
								<input type="hidden" name="restaurantId"
									value=<%=menu.getRestaurantId()%>> <input
									type="hidden" name="action" value="add"> <input
									type="hidden" name="quantity" value="1">

								<button class="btn-add">
									<i class="fa-solid fa-cart-plus"></i> Add
								</button>
							</form>
						</div>
					</div>
				</div>
				<%
				}
				%>
				<!-- FOOTER -->
				<footer class="footer">
					<p class="footer-bottom">© 2026 FoodieExpress. All rights
						reserved. Built as a Java Full Stack Project.</p>
				</footer>
</body>
</html>
