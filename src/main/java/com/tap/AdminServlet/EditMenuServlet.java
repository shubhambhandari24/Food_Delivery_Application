package com.tap.AdminServlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImple.MenuDAOImple;
import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Menu;
import com.tap.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/EditMenuServlet")
public class EditMenuServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		MenuDAOImple mdao = new MenuDAOImple();
		
		Menu menu = mdao.getMenu(id);
		req.setAttribute("menu", menu);
		RestaurantDAOimple rdao = new RestaurantDAOimple();
		List<Restaurant> restaurants = rdao.getAllRestaurant();
		req.setAttribute("restaurants", restaurants);
		req.getRequestDispatcher("admin/editMenu.jsp").forward(req, resp);
	}

}
