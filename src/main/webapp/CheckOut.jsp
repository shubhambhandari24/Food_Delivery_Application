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
:root {
	--primary: #FF4B2B;
	--primary-dark: #E03A1A;
	--primary-light: #FF8A3D;
	--secondary: #FFC107;
	--dark: #121214;
	--panel-bg: rgba(30, 30, 38, 0.95);
	--input-bg: rgba(20, 20, 25, 0.6);
	--gray: #A0A5B5;
	--gray-light: #4E5262;
	--bg: #1A1A22;
	--white: #FFFFFF;
	--border: rgba(240, 229, 220, 0.08);
	--radius-sm: 10px;
	--radius-md: 18px;
	--shadow-md: 0 10px 30px rgba(0, 0, 0, 0.4);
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

/* NAVBAR */
.navbar {
	position: sticky;
	top: 0;
	z-index: 1000;
	background: #1E1E26;
	border-bottom: 1px solid var(--border);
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
	color: var(--white);
	display: flex;
	align-items: center;
	gap: 8px;
}

.logo span {
	color: var(--primary);
}

.nav-links {
	display: flex;
	align-items: center;
	gap: 30px;
}

.nav-links a {
	font-weight: 600;
	font-size: 15px;
	color: var(--gray);
	transition: color .2s;
}

.nav-links a:hover, .nav-links a.active {
	color: var(--primary);
}

/* PAGE HEADER */
.page-header {
	padding: 40px 0 10px;
}

.page-header h1 {
	font-size: 32px;
	font-weight: 800;
	letter-spacing: -0.5px;
}

.page-header p {
	color: var(--gray);
	font-size: 14px;
	margin-top: 4px;
}

/* CHECKOUT LAYOUT */
.checkout-layout {
	display: grid;
	grid-template-columns: 1fr 440px;
	gap: 32px;
	padding: 20px 0 80px;
	align-items: start;
}

.panel {
	background: var(--panel-bg);
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	border: 1px solid var(--border);
	padding: 32px;
}

.panel h2 {
	font-size: 20px;
	font-weight: 700;
	margin-bottom: 24px;
	letter-spacing: -0.3px;
}

/* FORM STYLING */
.form-group {
	margin-bottom: 20px;
}

.form-group label {
	display: block;
	font-size: 13px;
	font-weight: 600;
	color: var(--white);
	margin-bottom: 8px;
}

.form-control {
	width: 100%;
	padding: 14px 16px;
	background: var(--input-bg);
	border: 1px solid var(--gray-light);
	border-radius: var(--radius-sm);
	color: var(--white);
	font-size: 14px;
	transition: border-color 0.2s;
}

.form-control:focus {
	outline: none;
	border-color: var(--primary);
}

.form-control::placeholder {
	color: var(--gray-light);
}

select.form-control {
	appearance: none;
	background-image: url("data:image/svg+xml;utf8,<svg fill='white' height='24' viewBox='0 0 24 24' width='24' xmlns='http://www.w3.org/2000/svg'><path d='M7 10l5 5 5-5z'/><path d='M0 0h24v24H0z' fill='none'/></svg>");
	background-repeat: no-repeat;
	background-position: right 16px center;
}

/* SIDEBAR SUMMARY */
.summary-card {
	background: var(--panel-bg);
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	border: 1px solid var(--border);
	padding: 32px;
}

.summary-card h2 {
	font-size: 20px;
	font-weight: 700;
	margin-bottom: 24px;
}

.item-list {
	margin-bottom: 20px;
}

.summary-item-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 12px 0;
	border-bottom: 1px solid rgba(255, 255, 255, 0.05);
	font-size: 14.5px;
}

.summary-item-row .item-name {
	font-weight: 500;
}

.summary-item-row .item-qty {
	color: var(--gray);
	margin-left: 20px;
	font-size: 13px;
}

.summary-item-row .item-price {
	color: var(--primary-light);
	font-weight: 600;
}

.fee-section {
	margin-top: 16px;
	border-bottom: 1px solid rgba(255, 255, 255, 0.05);
	padding-bottom: 16px;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	font-size: 14px;
	color: var(--gray);
	margin: 10px 0;
}

.summary-row span:last-child {
	color: var(--white);
	font-weight: 500;
}

.grand-total-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	font-size: 20px;
	font-weight: 800;
	margin: 24px 0;
}

.grand-total-row span:last-child {
	color: var(--primary-light);
}

/* BUTTONS */
.btn-place-order {
	display: block;
	width: 100%;
	padding: 16px;
	background: #FFF0ED;
	color: #FF4B2B;
	border: none;
	border-radius: 50px;
	font-weight: 700;
	font-size: 15px;
	cursor: pointer;
	transition: background 0.2s;
	margin-bottom: 12px;
	text-align: center;
}

.btn-place-order:hover {
	background: #FFE5E0;
}

.btn-back {
	display: block;
	width: 100%;
	padding: 14px;
	background: transparent;
	color: var(--primary);
	border: 1px solid var(--primary);
	border-radius: 50px;
	font-weight: 700;
	font-size: 14px;
	cursor: pointer;
	text-align: center;
	transition: background 0.2s;
}

.btn-back:hover {
	background: rgba(255, 75, 43, 0.08);
}

/* FOOTER */
.footer {
	background: #121214;
	padding: 30px 0;
	text-align: center;
	border-top: 1px solid var(--border);
}

.footer-bottom {
	font-size: 13px;
	color: var(--gray-light);
}

@media (max-width: 900px) {
	.checkout-layout {
		grid-template-columns: 1fr;
	}
}
</style>
</head>
<body>

	<nav class="navbar">
		<div class="nav-container">
			<a href="home.html" class="logo"><i class="fa-solid fa-utensils"></i>Foodie<span>Express</span></a>
			<ul class="nav-links">
				<li><a href="home.html">Home</a></li>
				<li><a href="home">Restaurants</a></li>
				<li><a href="Orders.html">Orders</a></li>
				<li><a href="Profile.html">Profile</a></li>
			</ul>
		</div>
	</nav>

	<div class="container">
		<div class="page-header">
			<h1>Checkout</h1>
			<p>Confirm your delivery details and place your order</p>
		</div>
		<% Cart cart=(Cart)session.getAttribute("cart");
			int restaurantId=(int)session.getAttribute("restaurantId");
			int totalAmount=0;
			int DeliveryFee=40;
			int platformFee=10;
			if(cart!=null && !cart.getItems().isEmpty()){
				for( CartItem item:cart.getItems().values()){
					totalAmount+=item.getgrandTotal();
				}
				double finalAmt=totalAmount+DeliveryFee+platformFee;
			
		%>

		<div class="checkout-layout">
			<main class="checkout-main">
				<div class="panel">
					<h2>Delivery Details</h2>
					
					<form id="checkoutForm" action="CheckOutServlet" method="post">
						<div class="form-group">
							<label>Full Name</label>
							<input type="text" name="name" class="form-control" placeholder="Enter your full name" required>
						</div>
						
						<div class="form-group">
							<label>Mobile Number</label>
							<input type="tel" name="phone" class="form-control" placeholder="Enter your mobile number" required>
						</div>
						
						<div class="form-group">
							<label>Delivery Address</label>
							<textarea name="address" class="form-control" rows="3" placeholder="Enter your complete delivery address" required></textarea>
						</div>
						
						<div class="form-group">
							<label>Payment Method</label>
							<select name="payment" class="form-control" required>
								<option value="" disabled selected>Select Payment Method</option>
								<option value="COD">Cash On Delivery</option>
								<option value="Cash">UPI / Net Banking</option>
								<option value="Credit Card">Credit / Debit Card</option>
							</select>
						</div>
					</form>
					
				</div>
			</main>

			<aside class="summary-card">
				<h2>Order Summary</h2>
				<% for(CartItem item:cart.getItems().values()) {%>
				<div class="item-list">
					<div class="summary-item-row">
						<span>
							<span class="item-name"><%=item.getName() %></span>
							<span class="item-qty"><%=item.getQuantity() %></span>
						</span>
						<span class="item-price">₹<%=item.getPrice() %></span>
					</div>
					<%
					}
			
				%>
				</div>

				<div class="fee-section">
					<div class="summary-row">
						<span>Item Total</span><span>₹<%= totalAmount %></span>
					</div>
					<div class="summary-row">
						<span>Delivery Fee</span><span>₹<%= DeliveryFee%></span>
					</div>
					<div class="summary-row">
						<span>Platform Fee</span><span>₹<%=platformFee %></span>
					</div>
				</div>

				<div class="grand-total-row">
					<span>Total</span><span>₹<%= finalAmt %></span>
				</div>
			
				
				<% session.setAttribute("finalAmt", finalAmt); %>
				<input type="hidden" name="restaurantId" value="<%=restaurantId%>">
				<input type="hidden" name="totalAmount" value="<%=finalAmt%>">
				
				<button type="submit" form="checkoutForm" class="btn-place-order">Place Order</button>
				<a href="Cart.jsp" class="btn-back">Back to Cart</a>
			</aside>
				<%
				}
			%>
		</div>
	</div>

	<footer class="footer">
		<p class="footer-bottom">© 2026 FoodieExpress. All rights reserved. Built as a Java Full Stack Project.</p>
	</footer>

</body>
</html>