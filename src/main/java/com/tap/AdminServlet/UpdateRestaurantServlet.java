package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;	
@WebServlet("/UpdateRestaurantServlet")
public class UpdateRestaurantServlet extends HttpServlet{
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	int restaurantId = Integer.parseInt(req.getParameter("RestaurantId"));
	String name = req.getParameter("name");
	String Culsinetype = req.getParameter("Culsinetype");
	int deliveryTime = Integer.parseInt(req.getParameter("deliveryTime"));
	String address = req.getParameter("address");
	double rating = Double.parseDouble(req.getParameter("rating"));
	boolean isActive = Boolean.parseBoolean(req.getParameter("isActive"));
	String imagepath = req.getParameter("imagepath");
	Restaurant r = new Restaurant(restaurantId, name, Culsinetype, deliveryTime, address, rating, isActive, imagepath);
	RestaurantDAOimple rdao = new RestaurantDAOimple();
	rdao.updateRestaurant(r);
	resp.sendRedirect("RestaurantListServlet");
}
}
