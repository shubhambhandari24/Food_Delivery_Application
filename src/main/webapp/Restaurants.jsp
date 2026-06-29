<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tap.model.Restaurant"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Restaurants | FoodieExpress</title>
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

/* PAGE HEADER */
.page-header {
	background: linear-gradient(135deg, #FF4B2B, #FF8A3D);
	padding: 46px 0;
	color: #fff;
}

.page-header h1 {
	font-size: 32px;
	font-weight: 800;
	margin-bottom: 8px;
}

.page-header p {
	opacity: .95;
	font-size: 14.5px;
}

/* FILTER BAR */
.filter-bar {
	background: #fff;
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	padding: 18px 22px;
	margin: -28px auto 36px;
	display: flex;
	gap: 16px;
	flex-wrap: wrap;
	align-items: center;
	position: relative;
	z-index: 5;
}

.filter-search {
	flex: 1;
	min-width: 220px;
	display: flex;
	align-items: center;
	gap: 10px;
	background: var(--bg);
	border: 1px solid var(--border);
	border-radius: 50px;
	padding: 10px 18px;
}

.filter-search i {
	color: var(--gray);
}

.filter-search input {
	border: none;
	outline: none;
	background: transparent;
	font-family: 'Inter';
	font-size: 14px;
	width: 100%;
}

.filter-chip {
	display: flex;
	align-items: center;
	gap: 8px;
	background: var(--bg);
	border: 1px solid var(--border);
	border-radius: 50px;
	padding: 10px 16px;
	font-size: 13.5px;
	font-weight: 600;
	cursor: pointer;
	color: var(--dark);
}

.filter-chip select {
	border: none;
	background: transparent;
	outline: none;
	font-family: 'Inter';
	font-weight: 600;
	font-size: 13.5px;
	color: var(--dark);
}

.filter-chip i {
	color: var(--primary);
}

.filter-chip.active {
	background: #FFF3EC;
	border-color: var(--primary-light);
	color: var(--primary-dark);
}

/* RESULTS HEADER */
.results-head {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 24px;
	flex-wrap: wrap;
	gap: 10px;
}

.results-head h3 {
	font-size: 18px;
}

.results-head span {
	color: var(--gray);
	font-size: 13.5px;
}

/* RESTAURANT GRID */
.restaurant-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
	gap: 26px;
	padding-bottom: 70px;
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

.btn-view-menu.disabled {
	background: var(--gray-light);
	pointer-events: none;
}

/* FOOTER */
.footer {
	background: var(--dark);
	color: #fff;
	padding: 55px 0 20px;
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

.footer-bottom {
	text-align: center;
	padding-top: 20px;
	font-size: 13px;
	color: #9CA3AF;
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
	.filter-bar {
		flex-direction: column;
		align-items: stretch;
	}
	.footer-grid {
		grid-template-columns: 1fr;
	}
}
</style>
</head>
<body>

	<!-- NAVBAR -->
	<nav class="navbar">
		<div class="nav-container">
			<a href="home.jsp" class="logo"><i class="fa-solid fa-utensils"></i>Foodie<span>Express</span></a>
			<input type="checkbox" id="nav-toggle">
			<ul class="nav-links">
				<li><a href="home.jsp">Home</a></li>
				<li><a href="RestaurantServlet" class="active">Restaurants</a></li>
				<li><a href="OrderHistoryServlet">Orders</a></li>
				<li><a href="Profile.jsp">Profile</a></li>
				<li><a href="Cart.jsp" class="cart-link"><i
						class="fa-solid fa-cart-shopping"></i> Cart<span
						class="cart-badge">3</span></a></li>
				<li><a href="login.html" class="btn-login">Login</a></li>
				<li><a href="Signup.jsp" class="btn-signup">Sign Up</a></li>
			</ul>
			<label for="nav-toggle" class="hamburger"><i
				class="fa-solid fa-bars"></i></label>
		</div>
	</nav>

	<!-- PAGE HEADER -->
	<header class="page-header">
		<div class="container">
			<h1>Restaurants Near You</h1>
			<p>Discover the best food & drinks in your area</p>
		</div>
	</header>

	<div class="container">

		<!-- FILTER BAR -->
		<div class="filter-bar">
			<div class="filter-search">
				<i class="fa-solid fa-magnifying-glass"></i> <input type="text"
					placeholder="Search for restaurant or cuisine">
			</div>
			<div class="filter-chip active">
				<i class="fa-solid fa-circle-check"></i> Open Now
			</div>
			<div class="filter-chip">
				<i class="fa-solid fa-sliders"></i> <select
					onchange="location=this.value;">
					<option value="">Sort</option>
					<option value="RestaurantServlet?sort=rating">Rating</option>
					<option value="RestaurantServlet?sort=delivery">Delivery
						Time</option>
					<option value="RestaurantServlet?sort=name">Name A-Z</option>
				</select>
			</div>
			<div class="filter-chip">
				<i class="fa-solid fa-bowl-food"></i><select onchange="location=this.value;">
    <option value="RestaurantServlet">All Cuisines</option>
    <option value="RestaurantServlet?cuisine=North Indian">North Indian</option>
    <option value="RestaurantServlet?cuisine=South Indian">South Indian</option>
    <option value="RestaurantServlet?cuisine=Chinese">Chinese</option>
    <option value="RestaurantServlet?cuisine=Italian">Italian</option>
    <option value="RestaurantServlet?cuisine=Fast Food">Fast Food</option>
</select>
			</div>
		</div>

		<div class="results-head">
			<h3>All Restaurants</h3>
			<span></span>
		</div>

		<!-- RESTAURANT GRID -->
		<div class="restaurant-grid">
			<%
			List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
			for (Restaurant restaurant : allRestaurants) {
			%>
			<div class="restaurant-card">
				<div class="card-img-wrap">
					<img src="<%=restaurant.getImagepath()%>"
						alt="<%=restaurant.getName()%>"> <span
						class="status-badge open">Open</span> <span class="rating-badge"><i
						class="fa-solid fa-star"></i> <%=restaurant.getRating() %></span>
				</div>
				<div class="card-body">
					<h3><%=restaurant.getName()%></h3>
					<p class="cuisine-tag"><%=restaurant.getCulsinetype()%></p>
					<div class="card-meta">
						<span class="delivery-pill"><i class="fa-solid fa-bolt"></i>
							<%=restaurant.getDeliveryTime()%> mins</span> <span><i
							class="fa-solid fa-location-dot"></i> <%=restaurant.getAddress()%></span>
					</div>
					<a
						href="MenuServlet?restaurantId=<%=restaurant.getRestaurantId()%>"
						class="btn-view-menu">View Menu</a>
				</div>
			</div>
			<%
			}
			%>
		</div>
		<%-- close restaurant-grid --%>
	</div>
	<%-- close container --%>

	<footer class="footer">
		<div class="container">
			<div class="footer-grid">
				<div class="footer-about">
					<div class="footer-logo">
						<i class="fa-solid fa-utensils"></i> FoodieExpress
					</div>
					<p>Your favorite food, delivered fast. Discover the best
						restaurants in your city, all in one place.</p>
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
						<li><a href="Restaurants.jsp">Restaurants</a></li>
						<li><a href="Orders.html">My Orders</a></li>
						<li><a href="Cart.html">My Cart</a></li>
					</ul>
				</div>
				<div>
					<h4>Get Help</h4>
					<ul>
						<li><a href="#">Contact Us</a></li>
						<li><a href="#">FAQs</a></li>
						<li><a href="#">Terms &amp; Privacy</a></li>
					</ul>
				</div>
			</div>
			<p class="footer-bottom">© 2026 FoodieExpress. All rights
				reserved. Built as a Java Full Stack Project.</p>
		</div>
	</footer>
</body>
</html>
