package com.tap.Servlet;

import java.io.IOException;
import java.net.ResponseCache;

import com.tap.DAOImple.MenuDAOImple;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet  extends HttpServlet{
@Override
protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		Integer restaurantId = (Integer)session.getAttribute("restaurantId");
		Integer newRestaurantId = Integer.parseInt(req.getParameter("restaurantId"));
		if(cart==null || restaurantId!=newRestaurantId) {
			 cart = new Cart();
			 session.setAttribute("cart", cart);
			 session.setAttribute("restaurantId", restaurantId);
			 
			 
		}
			 
			 
			 String action = req.getParameter("action");
			 if(action.equals("add")) {
				 addItemToCart(req,cart);
			 }else if(action.equals("update")) {
				 updateCart(req,cart);
			 }else if(action.equals("delete")) {
				 deletefromCart(req,cart);
			 }
			 resp.sendRedirect("Cart.jsp");
			 
		
}
private void addItemToCart(HttpServletRequest req, Cart cart) {
	int menuId = Integer.parseInt(req.getParameter("menuId"));
	int quantity = Integer.parseInt(req.getParameter("quantity"));
	MenuDAOImple menuDAOImple = new MenuDAOImple();
	Menu menu = menuDAOImple.getMenu(menuId);
	if(menu!=null) {
		CartItem cartItem = new CartItem(menuId, menu.getRestaurantId(), menu.getItemName(), menu.getPrice(),quantity);
		Cart.addItem(cartItem);
		HttpSession session = req.getSession();
		session.setAttribute("restaurantId", menu.getRestaurantId());
		
	}
	
	
}
private void updateCart(HttpServletRequest req, Cart cart) {
	int menuId = Integer.parseInt(req.getParameter("menuId"));
	int quantity = Integer.parseInt(req.getParameter("quantity"));
	cart.updateItem(menuId, quantity);
}	

private void deletefromCart(HttpServletRequest req, Cart cart) {
	int menuId = Integer.parseInt(req.getParameter("menuId"));
	
	cart.deleteItem(menuId);
}


}
