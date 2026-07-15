package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.MenuDAOImple;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/UpdateMenuServlet")
public class UpdateMenuServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			int menuId = Integer.parseInt(req.getParameter("menuId"));
			int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
			String itemName = req.getParameter("itemName");
			double price = Double.parseDouble(req.getParameter("price"));
			String Category = req.getParameter("Category");
			boolean isAvailable = Boolean.parseBoolean(req.getParameter("isAvailable"));
			String imagepath = req.getParameter("imagepath");
			Menu m = new Menu(menuId, restaurantId, itemName, price, isAvailable, Category, imagepath);
			MenuDAOImple mdao = new MenuDAOImple();
			mdao.updateMenu(m);
			resp.sendRedirect("MenuListServlet");
	}

}
