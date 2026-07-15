package com.tap.AdminServlet;
import java.io.IOException;

import com.tap.DAOImple.MenuDAOImple;
import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddMenuServlet")
public class AddMenuServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req,
			HttpServletResponse resp)throws ServletException, IOException {
		RestaurantDAOimple rdao = new RestaurantDAOimple();
		req.setAttribute("restaurants",rdao.getAllRestaurant());
		req.getRequestDispatcher("admin/addMenu.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req,
			HttpServletResponse resp)
					throws ServletException, IOException {
		int restaurantId =Integer.parseInt(req.getParameter("restaurantId"));
		String itemName =req.getParameter("itemName");
		double price =Double.parseDouble(req.getParameter("price"));
		boolean isAvailable =Boolean.parseBoolean(req.getParameter("isAvailable"));
		String category =req.getParameter("Category");
		String imagepath =req.getParameter("imagepath");
		Menu menu =new Menu(restaurantId,itemName,price,isAvailable,category,imagepath);
		MenuDAOImple dao = new MenuDAOImple();
		dao.addMenu(menu);
		resp.sendRedirect("MenuListServlet");
	}
}