package com.tap.Servlet;
import java.io.IOException;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAOImple.OrderItemDAOImple;
import com.tap.DAOImple.OrderTableDAOImple;
import com.tap.DAOImple.RestaurantDAOimple;

import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Customer;
import com.tap.model.OrderItem;
import com.tap.model.OrderTable;
import com.tap.model.Restaurant;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckOutServlet")

public class CheckOutServlet extends HttpServlet{

	@Override

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession();
		Customer customer = (Customer)session.getAttribute("customer");
		Cart cart = (Cart)session.getAttribute("cart");
		int restaurantId = (int)session.getAttribute("restaurantId");
		Double totalAmount =(Double)session.getAttribute("finalAmt");
		String payment = req.getParameter("payment");	
		if(customer == null){

		    session.setAttribute("redirectAfterLogin", "CheckOut.jsp");
		    

		    resp.sendRedirect("Login.html");
		    return;
		}
		if(customer!=null && cart!=null && !cart.getItems().isEmpty()) {

			OrderTable orderTable = new OrderTable();
			orderTable.setUserId(customer.getUserId());
			orderTable.setRestaurantId(restaurantId);
			orderTable.setOrderDate(new Timestamp(System.currentTimeMillis()));
			orderTable.setTotalAmount(totalAmount);
			orderTable.setStatus("Delivered");
			orderTable.setPaymentMethod(payment);
			OrderTableDAOImple orderTableDAOImple = new OrderTableDAOImple();
			int orderId = orderTableDAOImple.addOrderTable(orderTable);
			OrderItem orderItem = new OrderItem();
			orderItem.setOrderId(orderId);

			List<String> orderItemsList = new ArrayList<>();

			for(CartItem item:cart.getItems().values()) {

				orderItem.setMenuId(item.getMenuId());
				orderItem.setQuantity(item.getQuantity());
				orderItem.setItemTotal(item.getgrandTotal());
				OrderItemDAOImple orderItemDAOImple = new OrderItemDAOImple();
				orderItemDAOImple.addOrderItem(orderItem);

				orderItemsList.add("{\"name\":\"" + item.getName() + "\",\"quantity\":" + item.getQuantity() + ",\"price\":" + item.getPrice() + ",\"total\":" + item.getgrandTotal() + "}");
			}

				RestaurantDAOimple restaurantDAO = new RestaurantDAOimple();
				Restaurant restaurant = restaurantDAO.getRestaurant(restaurantId);
				String restaurantName = (restaurant != null) ? restaurant.getName() : "FoodieExpress Partner";
				N8nWebhookService.sendOrderConfirmation(
					customer.getName(),
					customer.getEmail_id(),
					restaurantName,
					orderId,
					totalAmount,
					payment,
					orderItemsList
				);

				session.removeAttribute("cart");
				session.removeAttribute("restaurantId");
				session.removeAttribute("finalAmt");
				resp.sendRedirect("OrderConfirm.jsp");
		}else {
			
			resp.sendRedirect("Cart.jsp");

		}


	}

} 

