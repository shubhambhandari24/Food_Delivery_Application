package com.tap.AdminServlet;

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
@WebServlet("/RestaurantListServlet")
public class RestaurantListServlet extends HttpServlet{
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		RestaurantDAOimple rdao = new RestaurantDAOimple();
		List<Restaurant> restaurants = rdao.getAllRestaurant();
		req.setAttribute("restaurants", restaurants);
		RequestDispatcher rd = req.getRequestDispatcher("admin/restaurants.jsp");
		rd.forward(req, resp);
}
}
