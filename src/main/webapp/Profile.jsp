<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.Customer"%>

<%
Customer customer = (Customer) session.getAttribute("customer");

if(customer == null){
    response.sendRedirect("Login.html");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Profile | FoodieExpress</title>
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
	max-width: 1100px;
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

/* PROFILE HERO */
.profile-hero {
	background: linear-gradient(135deg, #FF4B2B, #FF8A3D);
	padding: 50px 0 80px;
	margin-bottom: -55px;
}

.profile-card-top {
	max-width: 1100px;
	margin: 0 auto;
	padding: 0 24px;
	display: flex;
	align-items: center;
	gap: 22px;
	color: #fff;
}

.avatar-circle {
	width: 84px;
	height: 84px;
	border-radius: 50%;
	background: rgba(255, 255, 255, .25);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 32px;
	font-weight: 800;
	border: 3px solid rgba(255, 255, 255, .5);
}

.profile-hero h1 {
	font-size: 26px;
	font-weight: 800;
}

.role-pill {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	background: rgba(255, 255, 255, .22);
	padding: 4px 14px;
	border-radius: 50px;
	font-size: 12.5px;
	font-weight: 700;
	margin-top: 8px;
}

.profile-layout {
	display: grid;
	grid-template-columns: 300px 1fr;
	gap: 28px;
	padding: 0 0 80px;
	position: relative;
	z-index: 5;
	align-items: start;
}

/* SIDEBAR */
.profile-sidebar {
	background: #fff;
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	padding: 10px;
}

.sidebar-link {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 14px 16px;
	border-radius: var(--radius-sm);
	font-weight: 600;
	font-size: 14.5px;
	color: var(--gray);
	transition: .2s;
}

.sidebar-link i {
	width: 20px;
	text-align: center;
	color: var(--gray-light);
}

.sidebar-link:hover {
	background: var(--bg);
}

.sidebar-link.active {
	background: #FFF3EC;
	color: var(--primary-dark);
}

.sidebar-link.active i {
	color: var(--primary);
}

.sidebar-link.danger {
	color: var(--danger);
}

.sidebar-link.danger i {
	color: var(--danger);
}

/* MAIN PANEL */
.panel {
	background: #fff;
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	padding: 28px;
	margin-bottom: 24px;
}

.panel-head {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 22px;
}

.panel-head h3 {
	font-size: 18px;
}

.btn-edit {
	background: #FFF3EC;
	color: var(--primary-dark);
	border: none;
	padding: 9px 18px;
	border-radius: 50px;
	font-weight: 700;
	font-size: 13px;
	cursor: pointer;
	display: flex;
	align-items: center;
	gap: 7px;
}

.btn-edit:hover {
	background: var(--primary);
	color: #fff;
}

.form-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 18px;
}

.form-group {
	margin-bottom: 6px;
}

.form-group.full {
	grid-column: 1/-1;
}

.form-group label {
	display: block;
	font-size: 12.5px;
	font-weight: 700;
	color: var(--gray);
	margin-bottom: 7px;
	text-transform: uppercase;
	letter-spacing: .4px;
}

.form-group .static-field {
	padding: 13px 16px;
	border: 1.5px solid var(--border);
	border-radius: var(--radius-sm);
	font-size: 14px;
	background: var(--bg);
	color: var(--dark);
	display: flex;
	align-items: center;
	gap: 10px;
}

.form-group .static-field i {
	color: var(--primary);
	width: 16px;
}

.stat-cards {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 18px;
}

.stat-mini {
	background: var(--bg);
	border: 1px solid var(--border);
	border-radius: var(--radius-sm);
	padding: 20px;
	text-align: center;
}

.stat-mini i {
	font-size: 22px;
	color: var(--primary);
	margin-bottom: 10px;
}

.stat-mini h4 {
	font-size: 22px;
	font-weight: 800;
}

.stat-mini p {
	font-size: 12.5px;
	color: var(--gray);
	margin-top: 4px;
}

.btn-save {
	padding: 13px 32px;
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	color: #fff;
	border: none;
	border-radius: 50px;
	font-weight: 700;
	font-size: 14px;
	cursor: pointer;
	margin-top: 8px;
}

.btn-save:hover {
	box-shadow: 0 8px 20px rgba(255, 75, 43, .4);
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
	.profile-layout {
		grid-template-columns: 1fr;
	}
	.form-grid {
		grid-template-columns: 1fr;
	}
	.stat-cards {
		grid-template-columns: 1fr;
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
}

.profile-input, .profile-textarea {
	width: 100%;
	padding: 13px 16px;
	border: 1px solid #ddd;
	border-radius: 10px;
	font-size: 14px;
	outline: none;
	transition: .3s;
	background: #FFF9F5;
}

.profile-input:focus, .profile-textarea:focus {
	border-color: #FF4B2B;
}

.profile-textarea {
	resize: none;
	height: 90px;
}
.password-box{
    position:relative;
    width:100%;
}

.password-box input{
    width:100%;
    padding-right:45px;
}

.password-box i{
    position:absolute;
    right:15px;
    top:50%;
    transform:translateY(-50%);
    cursor:pointer;
    color:#777;
    font-size:18px;
    transition:.3s;
}

.password-box i:hover{
    color:#FF4B2B;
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
				<li><a href="home.jsp">Home</a></li>
				<li><a href="RestaurantServlet">Restaurants</a></li>
				<li><a href="OrderHistoryServlet">Orders</a></li>
				<li><a href="Profile.jsp" class="active">Profile</a></li>
				<li><a href="CartServlet" class="cart-link"><i
						class="fa-solid fa-cart-shopping"></i> Cart<span
						class="cart-badge">3</span></a></li>
				<li><a href="login.html" class="btn-login">Login</a></li>
				<li><a href="Signup.html" class="btn-signup">Sign Up</a></li>
			</ul>
			<label for="nav-toggle" class="hamburger"><i
				class="fa-solid fa-bars"></i></label>
		</div>
	</nav>

	<!-- PROFILE HERO -->
	<div class="profile-hero">
		<div class="profile-card-top">
			<div class="avatar-circle">
				<%=customer.getName().substring(0, 2).toUpperCase()%>
			</div>
			<div>
				<h1><%=customer.getName()%></h1>
				<span class="role-pill"><i class="fa-solid fa-circle-user"></i>
					<%=customer.getRole()%></span>
			</div>
		</div>
	</div>

	<div class="container">
		<div class="profile-layout">

			<!-- SIDEBAR -->
			<aside class="profile-sidebar">
				<a href="Profile.jsp" class="sidebar-link active"><i
					class="fa-solid fa-user"></i> My Profile</a> <a href="orders.html"
					class="sidebar-link"><i class="fa-solid fa-bag-shopping"></i>
					My Orders</a> <a href="CartServlet" class="sidebar-link"><i
					class="fa-solid fa-cart-shopping"></i> My Cart</a> <a href="#"
					class="sidebar-link"><i class="fa-solid fa-location-dot"></i>
					Saved Addresses</a> <a href="Login.html" class="sidebar-link danger"><i
					class="fa-solid fa-right-from-bracket"></i> Logout</a>
			</aside>

			<!-- MAIN -->
			<div class="profile-main">
				<form action="UpdateProfileServlet" method="post">
					<div class="panel">
						<div class="panel-head">
							<h3>Personal Information</h3>
							<button class="btn-edit">
								<i class="fa-solid fa-pen"></i> Edit Profile
							</button>
						</div>
						<div class="form-grid">
							<div class="form-group">
								<label>User ID</label> <input type="text" class="profile-input"
									value="<%=customer.getUserId()%>" readonly>
							</div>
							<div class="form-group">
								<label>Role</label> <input type="text" class="profile-input"
									value="<%=customer.getRole()%>" readonly>
							</div>
							<div class="form-group">
								<label>Full Name</label> <input type="text" name="name"
									class="profile-input" value="<%=customer.getName()%>">
							</div>
							<div class="form-group">
								<label>Email Address</label> <input type="email" name="email"
									class="profile-input" value="<%=customer.getEmail_id()%>">
							</div>
							<div class="form-group full">
								<label>Delivery Address</label>

								<textarea name="address" class="profile-textarea"><%=customer.getAddress()%></textarea>
							</div>
							<div class="form-group">
								<div class="password-box">
									<input type="password" id="password" name="password"
										class="profile-input" value="<%=customer.getPassword()%>">

									<i class="fa-solid fa-eye" id="togglePassword"></i>
								</div>
							</div>
						</div>
						<button type="submit" class="btn-save">Save Changes</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<!-- FOOTER -->
	<footer class="footer">
		<p class="footer-bottom">© 2026 FoodieExpress. All rights
			reserved. Built as a Java Full Stack Project.</p>
	</footer>

</body>
</html>
