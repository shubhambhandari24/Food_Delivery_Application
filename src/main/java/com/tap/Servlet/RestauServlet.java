package com.tap.Servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class RestauServlet extends HttpServlet{
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	RestaurantDAOimple rdao = new RestaurantDAOimple();
	List<Restaurant> allRestaurants = rdao.getAllRestaurant();
//	for (Restaurant restaurant : allRestaurants) {
//		System.out.println(restaurant);
//		
//	}
	req.setAttribute("allRestaurants", allRestaurants);
	RequestDispatcher rd = req.getRequestDispatcher("Restaurants.jsp");
	rd.forward(req, resp);
	
}
}
