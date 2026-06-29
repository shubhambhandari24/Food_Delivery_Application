<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Cart, com.tap.model.CartItem" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Checkout | FoodieExpress</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

/* ================= LIGHT MODE VARIABLES ================= */
:root {
	--primary: #FF4B2B;
	--primary-dark: #E03A1A;
	--primary-light: #FF8A3D;
	--secondary: #FFC107;

	--bg: #f5f6f8;
	--white: #111;
	--panel-bg: #ffffff;

	--input-bg: #f9f9f9;
	--gray: #666;
	--gray-light: #ccc;

	--border: rgba(0, 0, 0, 0.08);

	--radius-sm: 10px;
	--radius-md: 18px;
	--shadow-md: 0 10px 25px rgba(0, 0, 0, 0.08);
}

/* ================= BASE ================= */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Inter', sans-serif;
	background: var(--bg);
	color: #111;
	line-height: 1.6;
}

h1, h2, h3, h4 {
	font-family: 'Poppins', sans-serif;
}

a {
	text-decoration: none;
	color: inherit;
}

.container {
	max-width: 1200px;
	margin: 0 auto;
	padding: 0 24px;
}

/* ================= NAVBAR ================= */
.navbar {
	position: sticky;
	top: 0;
	z-index: 1000;
	background: #ffffff;
	border-bottom: 1px solid #ddd;
}

.nav-container {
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
}

.logo span {
	color: var(--primary);
}

.nav-links {
	display: flex;
	gap: 30px;
}

.nav-links a {
	font-weight: 600;
	font-size: 15px;
	color: #555;
}

.nav-links a:hover,
.nav-links a.active {
	color: var(--primary);
}

/* ================= PAGE HEADER ================= */
.page-header {
	padding: 40px 0 10px;
}

.page-header h1 {
	font-size: 32px;
	font-weight: 800;
}

.page-header p {
	color: var(--gray);
	font-size: 14px;
}

/* ================= LAYOUT ================= */
.checkout-layout {
	display: grid;
	grid-template-columns: 1fr 420px;
	gap: 30px;
	padding: 20px 0 80px;
}

.panel,
.summary-card {
	background: var(--panel-bg);
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	border: 1px solid var(--border);
	padding: 28px;
	color: #111;
}

/* ================= FORM ================= */
.form-group {
	margin-bottom: 18px;
}

label {
	font-size: 13px;
	font-weight: 600;
}

.form-control {
	width: 100%;
	padding: 12px 14px;
	background: var(--input-bg);
	border: 1px solid var(--border);
	border-radius: var(--radius-sm);
	font-size: 14px;
}

.form-control:focus {
	outline: none;
	border-color: var(--primary);
}

/* ================= SUMMARY ================= */
.summary-item-row {
	display: flex;
	justify-content: space-between;
	padding: 10px 0;
	border-bottom: 1px solid #eee;
}

.item-name {
	font-weight: 600;
}

.item-qty {
	color: var(--gray);
	margin-left: 10px;
}

.item-price {
	color: var(--primary);
	font-weight: 600;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	margin: 10px 0;
	color: #444;
}

.grand-total-row {
	display: flex;
	justify-content: space-between;
	font-size: 20px;
	font-weight: 800;
	margin-top: 20px;
}

/* ================= BUTTONS ================= */
.btn-place-order {
	width: 100%;
	padding: 14px;
	background: var(--primary);
	color: #fff;
	border: none;
	border-radius: 50px;
	font-weight: 700;
	cursor: pointer;
	margin-top: 15px;
}

.btn-back {
	display: block;
	text-align: center;
	margin-top: 10px;
	padding: 12px;
	border: 1px solid var(--primary);
	border-radius: 50px;
	color: var(--primary);
}

/* ================= FOOTER ================= */
.footer {
	background: #fff;
	padding: 25px;
	text-align: center;
	border-top: 1px solid #ddd;
	font-size: 13px;
	color: #777;
}

/* ================= RESPONSIVE ================= */
@media (max-width: 900px) {
	.checkout-layout {
		grid-template-columns: 1fr;
	}
}

</style>
</head>

<body>

<!-- NAVBAR (SAME AS YOUR PROJECT) -->
<nav class="navbar">
	<div class="nav-container">
		<a href="home.jsp" class="logo">
			<i class="fa-solid fa-utensils"></i>Foodie<span>Express</span>
		</a>

		<ul class="nav-links">
			<li><a href="home.html">Home</a></li>
			<li><a href="home">Restaurants</a></li>
			<li><a href="Orders.html">Orders</a></li>
			<li><a href="Profile.jsp">Profile</a></li>
		</ul>
	</div>
</nav>

<div class="container">

	<div class="page-header">
		<h1>Checkout</h1>
		<p>Confirm your delivery details and place your order</p>
	</div>

<%
Cart cart = (Cart) session.getAttribute("cart");
int restaurantId = (int) session.getAttribute("restaurantId");

int totalAmount = 0;
int DeliveryFee = 40;
int platformFee = 10;

if (cart != null && !cart.getItems().isEmpty()) {

	for (CartItem item : cart.getItems().values()) {
		totalAmount += item.getgrandTotal();
	}

	double finalAmt = totalAmount + DeliveryFee + platformFee;
%>

<div class="checkout-layout">

	<!-- LEFT SIDE -->
	<div class="panel">

		<h2>Delivery Details</h2>

		<form id="checkoutForm" action="CheckOutServlet" method="post">

			<div class="form-group">
				<label>Full Name</label>
				<input type="text" name="name" class="form-control" required>
			</div>

			<div class="form-group">
				<label>Mobile Number</label>
				<input type="tel" name="phone" class="form-control" required>
			</div>

			<div class="form-group">
				<label>Address</label>
				<textarea name="address" class="form-control" rows="3" required></textarea>
			</div>

			<div class="form-group">
				<label>Payment Method</label>
				<select name="payment" class="form-control" required>
					<option disabled selected>Select</option>
					<option value="COD">Cash On Delivery</option>
					<option value="UPI">UPI</option>
					<option value="CARD">Card</option>
				</select>
			</div>

			<input type="hidden" name="restaurantId" value="<%=restaurantId%>">
			<input type="hidden" name="totalAmount" value="<%=finalAmt%>">

		</form>

	</div>

	<!-- RIGHT SIDE -->
	<div class="summary-card">

		<h2>Order Summary</h2>

		<div>
		<% for (CartItem item : cart.getItems().values()) { %>

			<div class="summary-item-row">
				<div>
					<span class="item-name"><%=item.getName()%></span>
					<span class="item-qty">x<%=item.getQuantity()%></span>
				</div>
				<div class="item-price">₹<%=item.getPrice()%></div>
			</div>

		<% } %>
		</div>

		<hr>

		<div class="summary-row">
			<span>Item Total</span>
			<span>₹<%=totalAmount%></span>
		</div>

		<div class="summary-row">
			<span>Delivery Fee</span>
			<span>₹<%=DeliveryFee%></span>
		</div>

		<div class="summary-row">
			<span>Platform Fee</span>
			<span>₹<%=platformFee%></span>
		</div>

		<div class="grand-total-row">
			<span>Total</span>
			<span>₹<%=finalAmt%></span>
		</div>

		<%
			session.setAttribute("finalAmt", finalAmt);
		%>

		<button type="submit" form="checkoutForm" class="btn-place-order">
			Place Order
		</button>

		<a href="Cart.jsp" class="btn-back">Back to Cart</a>

	</div>

</div>

<% } %>

</div>

<footer class="footer">
	© 2026 FoodieExpress. Built with Java Full Stack
</footer>

</body>
</html>