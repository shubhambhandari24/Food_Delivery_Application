package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/EditRestaurantServlet")
public class EditRestaurantServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		RestaurantDAOimple rdao = new RestaurantDAOimple();
		Restaurant restaurant = rdao.getRestaurant(id);
		req.setAttribute("restaurant", restaurant);
		req.getRequestDispatcher("admin/editRestaurant.jsp").forward(req, resp);
	}

}
