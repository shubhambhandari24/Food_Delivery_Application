<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.*" %>
<%@ page import="com.tap.model.OrderTable" %>

<%
List<OrderTable> orders = (List<OrderTable>)request.getAttribute("orders");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Orders | FoodieExpress</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<style>
  :root{
    --primary:#FF4B2B;--primary-dark:#E03A1A;--primary-light:#FF8A3D;--secondary:#FFC107;
    --dark:#1F2937;--gray:#6B7280;--gray-light:#9CA3AF;--bg:#FFF9F5;--white:#FFFFFF;
    --success:#1BA672;--success-bg:#E7F8F1;--danger:#E23744;--danger-bg:#FDECEC;
    --warning:#D97706;--warning-bg:#FEF3E2;--info:#2563EB;--info-bg:#EAF1FE;--border:#F0E5DC;
    --radius-sm:10px;--radius-md:18px;--radius-lg:28px;
    --shadow-sm:0 2px 10px rgba(31,41,55,.06);--shadow-md:0 10px 30px rgba(31,41,55,.1);--shadow-lg:0 20px 50px rgba(31,41,55,.16);
  }
  *{margin:0;padding:0;box-sizing:border-box;}
  body{font-family:'Inter',sans-serif;background:var(--bg);color:var(--dark);line-height:1.6;}
  h1,h2,h3,h4{font-family:'Poppins',sans-serif;}
  a{text-decoration:none;color:inherit;}
  ul{list-style:none;}
  img{max-width:100%;display:block;}
  .container{max-width:1100px;margin:0 auto;padding:0 24px;}

  /* NAVBAR */
  .navbar{position:sticky;top:0;z-index:1000;background:var(--white);box-shadow:var(--shadow-sm);}
  .nav-container{max-width:1200px;margin:0 auto;padding:14px 24px;display:flex;align-items:center;justify-content:space-between;}
  .logo{font-family:'Poppins';font-size:24px;font-weight:800;color:var(--dark);display:flex;align-items:center;gap:8px;}
  .logo i{color:var(--primary);}
  .logo span{color:var(--primary);}
  #nav-toggle{display:none;}
  .nav-links{display:flex;align-items:center;gap:30px;}
  .nav-links a{font-weight:600;font-size:15px;color:var(--dark);position:relative;padding:6px 0;transition:color .2s;}
  .nav-links a:hover,.nav-links a.active{color:var(--primary);}
  .nav-links a.active::after{content:'';position:absolute;bottom:-4px;left:0;width:100%;height:3px;background:var(--primary);border-radius:2px;}
  .btn-login{padding:9px 20px!important;border:2px solid var(--primary)!important;border-radius:50px!important;color:var(--primary)!important;}
  .btn-login:hover{background:var(--primary)!important;color:#fff!important;}
  .btn-signup{padding:9px 20px!important;background:linear-gradient(135deg,var(--primary),var(--primary-light))!important;color:#fff!important;border-radius:50px!important;box-shadow:0 6px 16px rgba(255,75,43,.35);}
  .btn-signup:hover{transform:translateY(-2px);box-shadow:0 10px 22px rgba(255,75,43,.45);}
  .cart-link{position:relative;display:flex;align-items:center;gap:6px;}
  .cart-badge{position:absolute;top:-9px;right:-14px;background:var(--secondary);color:var(--dark);font-size:11px;font-weight:700;padding:1px 6px;border-radius:50px;}
  .hamburger{display:none;font-size:22px;cursor:pointer;color:var(--dark);}

  /* PAGE HEADER */
  .page-header{padding:40px 0 10px;}
  .page-header h1{font-size:30px;font-weight:800;display:flex;align-items:center;gap:12px;}
  .page-header h1 i{color:var(--primary);}
  .page-header p{color:var(--gray);font-size:14px;margin-top:6px;}

  /* FILTER TABS */
  .order-tabs{display:flex;gap:10px;margin:26px 0 28px;flex-wrap:wrap;}
  .order-tab{padding:9px 20px;border-radius:50px;background:#fff;border:1.5px solid var(--border);font-weight:600;font-size:13.5px;cursor:pointer;transition:.2s;}
  .order-tab:hover{border-color:var(--primary-light);}
  .order-tab.active{background:linear-gradient(135deg,var(--primary),var(--primary-light));color:#fff;border-color:transparent;}

  /* ORDER CARD */
  .order-list{display:flex;flex-direction:column;gap:18px;padding-bottom:80px;}
  .order-card{background:#fff;border-radius:var(--radius-md);box-shadow:var(--shadow-sm);border:1px solid var(--border);padding:22px;transition:.25s;}
  .order-card:hover{box-shadow:var(--shadow-md);}
  .order-top{display:flex;justify-content:space-between;align-items:flex-start;flex-wrap:wrap;gap:14px;padding-bottom:16px;border-bottom:1px dashed var(--border);margin-bottom:16px;}
  .order-id-block{display:flex;align-items:center;gap:14px;}
  .resto-thumb{width:54px;height:54px;border-radius:14px;object-fit:cover;}
  .order-id-block h3{font-size:16.5px;margin-bottom:4px;}
  .order-id-block .order-id{font-size:12.5px;color:var(--gray);}
  .order-status{padding:6px 16px;border-radius:50px;font-size:12.5px;font-weight:700;display:flex;align-items:center;gap:6px;height:fit-content;}
  .order-status::before{content:'';width:7px;height:7px;border-radius:50%;background:currentColor;}
  .order-status.delivered{background:var(--success-bg);color:var(--success);}
  .order-status.preparing{background:var(--warning-bg);color:var(--warning);}
  .order-status.out-for-delivery{background:var(--info-bg);color:var(--info);}
  .order-status.cancelled{background:var(--danger-bg);color:var(--danger);}

  .order-bottom{display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:14px;}
  .order-meta{display:flex;gap:26px;flex-wrap:wrap;}
  .order-meta-item .label{font-size:11.5px;color:var(--gray-light);text-transform:uppercase;letter-spacing:.4px;margin-bottom:4px;}
  .order-meta-item .value{font-size:14.5px;font-weight:700;}
  .order-meta-item .value.total{color:var(--primary);font-size:16px;}
  .order-actions{display:flex;gap:10px;}
  .btn-outline{padding:9px 18px;border:1.5px solid var(--primary);color:var(--primary);background:#fff;border-radius:50px;font-weight:700;font-size:13px;cursor:pointer;}
  .btn-outline:hover{background:var(--primary);color:#fff;}
  .btn-fill{padding:9px 18px;border:none;background:linear-gradient(135deg,var(--primary),var(--primary-light));color:#fff;border-radius:50px;font-weight:700;font-size:13px;cursor:pointer;}
  .btn-fill:hover{box-shadow:0 8px 18px rgba(255,75,43,.35);}

  /* FOOTER */
  .footer{background:var(--dark);color:#fff;padding:40px 0 20px;text-align:center;}
  .footer-bottom{font-size:13px;color:#9CA3AF;}

  @media(max-width:768px){
    .nav-links{position:fixed;top:64px;left:0;right:0;background:#fff;flex-direction:column;align-items:flex-start;padding:20px 24px;gap:18px;box-shadow:var(--shadow-md);transform:translateY(-150%);opacity:0;transition:.3s;z-index:999;}
    #nav-toggle:checked ~ .nav-links{transform:translateY(0);opacity:1;}
    .hamburger{display:block;}
    .order-top{flex-direction:column;}
    .order-bottom{flex-direction:column;align-items:flex-start;}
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
      <li><a href="Restaurants.jsp">Restaurants</a></li>
      <li><a href="OrderHistoryServlet" class="active">Orders</a></li>
      <li><a href="profile.html">Profile</a></li>
      <li><a href="Cart.jsp" class="cart-link"><i class="fa-solid fa-cart-shopping"></i> Cart<span class="cart-badge">3</span></a></li>
      <li><a href="Login.html" class="btn-login">Login</a></li>
      <li><a href="Signup.html" class="btn-signup">Sign Up</a></li>
    </ul>
    <label for="nav-toggle" class="hamburger"><i class="fa-solid fa-bars"></i></label>
  </div>
</nav>

<div class="container">
  <div class="page-header">
    <h1><i class="fa-solid fa-bag-shopping"></i> My Orders</h1>
    <p>Track and view your past orders</p>
  </div>

  <div class="order-tabs">
    <div class="order-tab active">All Orders</div>
    <div class="order-tab">Preparing</div>
    <div class="order-tab">Out for Delivery</div>
    <div class="order-tab">Delivered</div>
    <div class="order-tab">Cancelled</div>
  </div>
  </div>

        <div class="order-list">

<%

if(orders != null && !orders.isEmpty()){

    for(OrderTable order : orders){

%>

<div class="order-card">

    <div class="order-top">

        <div class="order-id-block">

            <!-- Change these after joining restaurant table -->
            

            <div>
                <h3>Restaurant Name</h3>

                <span class="order-id">
                    Order ID : #ORD<%=order.getOrderId()%>
                </span>
            </div>

        </div>

        <%
            String cssClass = "";

            if(order.getStatus().equals("Delivered"))
                cssClass="delivered";
            else if(order.getStatus().equals("Cancelled"))
                cssClass="cancelled";
            else if(order.getStatus().equals("Preparing"))
                cssClass="preparing";
            else
                cssClass="out-for-delivery";
        %>

        <span class="order-status <%=cssClass%>">

            <%=order.getStatus()%>

        </span>

    </div>

    <div class="order-bottom">

        <div class="order-meta">

            <div class="order-meta-item">
                <div class="label">Total Amount</div>

                <div class="value total">

                    ₹<%=order.getTotalAmount()%>

                </div>
            </div>

            <div class="order-meta-item">

                <div class="label">Payment Method</div>

                <div class="value">

                    <%=order.getPaymentMethod()%>

                </div>

            </div>

            <div class="order-meta-item">

                <div class="label">Order Date</div>

                <div class="value">

                    <%=order.getOrderDate()%>

                </div>

            </div>

        </div>

        <div class="order-actions">

            <a href="OrderDetailsServlet?orderId=<%=order.getOrderId()%>">
    <button class="btn-fill">View Details</button>
</a>

        </div>

    </div>

</div>

<%

    }

}else{

%>

<h2 style="text-align:center;padding:80px;color:gray;">

No Orders Found

</h2>

<%

}

%>

</div>
<!-- FOOTER -->
<footer class="footer">
  <p class="footer-bottom">© 2026 FoodieExpress. All rights reserved. Built as a Java Full Stack Project.</p>
</footer>

</body>
</html>
