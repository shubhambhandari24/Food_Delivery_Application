package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.RestaurantDAOimple;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/DeleteRestaurantServlet")
public class DeleteRestaurantServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		RestaurantDAOimple rdao = new RestaurantDAOimple();
		rdao.deleteRestaurant(id);
		resp.sendRedirect("RestaurantListServlet");
	}
}
