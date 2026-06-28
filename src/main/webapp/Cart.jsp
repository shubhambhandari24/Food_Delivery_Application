<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.Cart , com.tap.model.CartItem"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cart | FoodieExpress</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<style>

/* ========================================
   ROOT VARIABLES  —  identical to home.html
   ======================================== */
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
	--danger: #E23744;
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

/* ========================================
   NAVBAR  —  identical to home.html
   ======================================== */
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

/* ========================================
   PAGE HEADER
   ======================================== */
.page-header {
	background: linear-gradient(135deg, #FF4B2B, #FF8A3D);
	padding: 46px 0;
	color: #fff;
}

.page-header h1 {
	font-size: 32px;
	font-weight: 800;
	margin-bottom: 6px;
}

.page-header p {
	opacity: .92;
	font-size: 14.5px;
}

/* ========================================
   CART SECTION
   ======================================== */
.cart-section {
	padding: 50px 0 80px;
}

/* ========================================
   CART CARD
   ======================================== */
.cart-card {
	background: var(--white);
	border-radius: var(--radius-md);
	box-shadow: var(--shadow-md);
	border: 1px solid var(--border);
	overflow: hidden;
}

.cart-card-header {
	padding: 22px 28px;
	border-bottom: 1px solid var(--border);
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.cart-card-header h2 {
	font-size: 20px;
	font-weight: 800;
	display: flex;
	align-items: center;
	gap: 10px;
}

.cart-card-header h2 i {
	color: var(--primary);
}

.items-pill {
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	color: #fff;
	font-size: 12px;
	font-weight: 700;
	padding: 4px 16px;
	border-radius: 50px;
	letter-spacing: .4px;
}

/* ========================================
   TABLE
   ======================================== */
.cart-table {
	width: 100%;
	border-collapse: collapse;
}

/* Head */
.cart-table thead tr {
	background: #FFF3EE;
}

.cart-table thead th {
	padding: 14px 22px;
	text-align: left;
	font-size: 11.5px;
	font-weight: 700;
	letter-spacing: .9px;
	text-transform: uppercase;
	color: var(--gray);
	border-bottom: 1px solid var(--border);
}

.cart-table thead th.c {
	text-align: center;
}

/* Body rows */
.cart-table tbody tr {
	border-bottom: 1px solid var(--border);
	transition: background .2s;
}

.cart-table tbody tr:last-child {
	border-bottom: none;
}

.cart-table tbody tr:hover {
	background: #FFFAF7;
}

.cart-table td {
	padding: 20px 22px;
	vertical-align: middle;
}

.cart-table td.c {
	text-align: center;
}

/* ── Item cell ── */
.item-cell {
	display: flex;
	align-items: center;
	gap: 16px;
}

.item-thumb {
	width: 66px;
	height: 66px;
	border-radius: 12px;
	object-fit: cover;
	flex-shrink: 0;
	border: 2px solid var(--border);
}

.item-info {
	display: flex;
	flex-direction: column;
	gap: 5px;
}

.item-name {
	font-family: 'Poppins';
	font-size: 16px;
	font-weight: 700;
	color: var(--dark);
}

.item-cat {
	display: inline-flex;
	align-items: center;
	gap: 5px;
	background: #FFF3EE;
	color: var(--primary-dark);
	font-size: 11.5px;
	font-weight: 700;
	padding: 3px 11px;
	border-radius: 50px;
	width: fit-content;
}

/* ── Price / Total ── */
.price-val {
	font-weight: 700;
	font-size: 15px;
	color: var(--primary);
	font-family: 'Poppins';
}

.total-val {
	font-weight: 800;
	font-size: 15px;
	color: var(--dark);
	font-family: 'Poppins';
}

/* ── Quantity controls ── */
.qty-wrap {
	display: inline-flex;
	align-items: center;
	border: 2px solid var(--border);
	border-radius: 50px;
	overflow: hidden;
	background: var(--bg);
}

.qty-btn {
	width: 36px;
	height: 36px;
	border: none;
	cursor: pointer;
	background: transparent;
	color: var(--gray);
	font-size: 13px;
	font-weight: 700;
	display: flex;
	align-items: center;
	justify-content: center;
	transition: .2s;
}

.qty-btn:hover {
	background: var(--primary);
	color: #fff;
}

.qty-num {
	min-width: 40px;
	text-align: center;
	font-family: 'Poppins';
	font-size: 15px;
	font-weight: 700;
	color: var(--dark);
	border-left: 1px solid var(--border);
	border-right: 1px solid var(--border);
	padding: 0 4px;
	line-height: 36px;
}

/* ── Remove button ── */
.btn-remove {
	background: transparent;
	border: 1.5px solid var(--danger);
	color: var(--danger);
	padding: 7px 18px;
	border-radius: 50px;
	font-size: 12.5px;
	font-weight: 700;
	cursor: pointer;
	transition: .2s;
	display: inline-flex;
	align-items: center;
	gap: 6px;
	white-space: nowrap;
}

.btn-remove:hover {
	background: var(--danger);
	color: #fff;
}

/* ========================================
   GRAND TOTAL ROW
   ======================================== */
.grand-total-row {
	background: #FFF3EE !important;
}

.grand-total-row td {
	padding: 22px 22px;
	border-top: 2px solid var(--primary) !important;
}

.grand-label {
	font-family: 'Poppins';
	font-size: 17px;
	font-weight: 800;
	color: var(--dark);
	display: flex;
	align-items: center;
	gap: 8px;
}

.grand-label i {
	color: var(--primary);
}

.grand-amount {
	font-family: 'Poppins';
	font-size: 22px;
	font-weight: 800;
	color: var(--primary);
}

/* ========================================
   BOTTOM ACTIONS
   ======================================== */
.cart-actions {
	padding: 22px 28px;
	border-top: 1px solid var(--border);
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 14px;
}

.btn-add-more {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	padding: 11px 24px;
	border: 2px solid var(--primary);
	border-radius: 50px;
	color: var(--primary);
	font-weight: 700;
	font-size: 14px;
	background: transparent;
	transition: .25s;
	cursor: pointer;
}

.btn-add-more:hover {
	background: var(--primary);
	color: #fff;
	transform: translateY(-2px);
}

.btn-checkout {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	padding: 12px 30px;
	background: linear-gradient(135deg, var(--primary), var(--primary-light));
	border: none;
	border-radius: 50px;
	color: #fff;
	font-weight: 700;
	font-size: 14px;
	box-shadow: 0 8px 20px rgba(255, 75, 43, .38);
	transition: .25s;
	cursor: pointer;
}

.btn-checkout:hover {
	transform: translateY(-2px);
	box-shadow: 0 12px 28px rgba(255, 75, 43, .50);
}

/* ========================================
   FOOTER  —  identical to Restaurants.jsp
   ======================================== */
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
	.footer-grid {
		grid-template-columns: 1fr 1fr;
	}
}

@media ( max-width :600px) {
	.footer-grid {
		grid-template-columns: 1fr;
	}
}

/* ========================================
   RESPONSIVE — cart table
   ======================================== */
@media ( max-width :700px) {
	.page-header h1 {
		font-size: 24px;
	}
	.cart-table thead {
		display: none;
	}
	.cart-table tbody tr {
		display: block;
		padding: 14px 0;
		border-bottom: 1px solid var(--border);
	}
	.cart-table td {
		display: flex;
		justify-content: space-between;
		align-items: center;
		padding: 8px 16px;
		border: none;
	}
	.cart-table td::before {
		content: attr(data-label);
		font-size: 11px;
		font-weight: 700;
		text-transform: uppercase;
		color: var(--gray-light);
		letter-spacing: .6px;
	}
	.grand-total-row td {
		display: flex;
		justify-content: space-between;
	}
}
</style>
</head>
<body>

	<nav class="navbar">
		<div class="nav-container">
			<a href="home.jsp" class="logo"><i class="fa-solid fa-utensils"></i>Foodie<span>Express</span></a>
			<input type="checkbox" id="nav-toggle">
			<ul class="nav-links">
				<li><a href="home.jsp">Home</a></li>
				<li><a href="RestaurantServlet">Restaurants</a></li>
				<li><a href="OrderHistoryServlet">Orders</a></li>
				<li><a href="Profile.html">Profile</a></li>
				<li><a href="Cart.jsp" class="cart-link active"> <i
						class="fa-solid fa-cart-shopping"></i> Cart
				</a></li>
				<li><a href="Login.html" class="btn-login">Login</a></li>
				<li><a href="Signup.html" class="btn-signup">Sign Up</a></li>
			</ul>
			<label for="nav-toggle" class="hamburger"><i
				class="fa-solid fa-bars"></i></label>
		</div>
	</nav>

	<header class="page-header">
		<div class="container">
			<h1>Your Cart</h1>
			<p>Review your selected food items</p>
		</div>
	</header>

	<%
	Cart cart = (Cart) session.getAttribute("cart");
	Integer restaurantId = (Integer) session.getAttribute("restaurantId");
	if (cart != null && !cart.getItems().values().isEmpty()) {
		double grandTotal = 0;
	%>

	<section class="cart-section">
		<div class="container">
			<div class="cart-card">

				<div class="cart-card-header">
					<h2>
						<i class="fa-solid fa-bag-shopping"></i> Order Items
					</h2>
					<span class="items-pill"><%=cart.getItems().size()%> Items</span>
				</div>

				<table class="cart-table">
					<thead>
						<tr>
							<th>Item</th>
							<th>Price</th>
							<th>Total</th>
							<th class="c">Quantity</th>
							<th class="c">Action</th>
						</tr>
					</thead>
					<tbody>

						<%
						for (CartItem item : cart.getItems().values()) {
							grandTotal = grandTotal + item.getgrandTotal();
						%>
						<tr>
							<td data-label="Item">
								<div class="item-cell">
									<div class="item-info">
										<span class="item-name"><%=item.getName()%></span>
									</div>
								</div>
							</td>
							<td data-label="Price"><span class="price-val">₹<%=item.getPrice()%></span></td>
							<td data-label="Total"><span class="total-val">₹<%=item.getgrandTotal()%></span></td>
							<td data-label="Quantity" class="c">
								<div class="qty-wrap">
									<form action="CartServlet" method="post"
										style="display: inline; margin: 0; padding: 0;">
										<input type="hidden" name="menuId"
											value="<%=item.getMenuId()%>"> <input type="hidden"
											name="restaurantId" value="<%=restaurantId%>"> <input
											type="hidden" name="action" value="update"> <input
											type="hidden" name="quantity"
											value="<%=item.getQuantity() - 1%>">
										<button class="qty-btn" type="submit"
											title="Decrease quantity">
											<i class="fa-solid fa-minus"></i>
										</button>
									</form>

									<span class="qty-num"><%=item.getQuantity()%></span>

									<form action="CartServlet" method="post"
										style="display: inline; margin: 0; padding: 0;">
										<input type="hidden" name="menuId"
											value="<%=item.getMenuId()%>"> <input type="hidden"
											name="restaurantId" value="<%=restaurantId%>"> <input
											type="hidden" name="action" value="update"> <input
											type="hidden" name="quantity"
											value="<%=item.getQuantity() + 1%>">
										<button class="qty-btn" type="submit"
											title="Increase quantity">
											<i class="fa-solid fa-plus"></i>
										</button>
									</form>
								</div>
								<form action="CartServlet">
									<input type="hidden" name="menuId"
										value="<%=item.getMenuId()%>"> <input type="hidden"
										name="restaurantId" value="<%=restaurantId%>"> <input
										type="hidden" name="action" value="delete">
									<td data-label="Action" class="c"><a href=".empty-cart"><button
												class="btn-remove">
												<i class="fa-solid fa-trash-can"></i> Remove
											</button></a>
								</form>

							</td>





						</tr>

						<%
						}
						%>

					</tbody>

					<tfoot>
						<tr class="grand-total-row">
							<td colspan="2"><span class="grand-label"><i
									class="fa-solid fa-receipt"></i> Grand Total</span></td>
							<td><span class="grand-amount">₹<%=grandTotal%></span></td>
							<td></td>
							<td></td>
						</tr>
					</tfoot>

				</table>

				<div class="cart-actions">
					<a href="MenuServlet?restaurantId=<%=restaurantId%>"
						class="btn-add-more"> <i class="fa-solid fa-plus"></i> Add
						More Items
					</a> <a href="CheckOut.jsp" class="btn-checkout"> <i
						class="fa-solid fa-lock"></i> Proceed to Checkout
					</a>
				</div>

			</div>
			<%
			} else {
			%>
			<div class="empty-cart" style="text-align: center; padding: 50px 0;">
				<h2>Your Cart Is Empty</h2>
				<p>Please add some new items from the menu</p>
				<br> <a class="btn-checkout" href="home">Browse more!!</a>
			</div>
			<%
			}
			%>
		</div>
	</section>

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
						<li><a href="home">Restaurants</a></li>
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