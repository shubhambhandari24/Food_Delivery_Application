package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.CustomerDAOImple;
import com.tap.DAOImple.MenuDAOImple;
import com.tap.DAOImple.OrderTableDAOImple;
import com.tap.DAOImple.RestaurantDAOimple;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		CustomerDAOImple cdao = new CustomerDAOImple();
		RestaurantDAOimple rdao = new RestaurantDAOimple();
		MenuDAOImple mdao = new MenuDAOImple();
		OrderTableDAOImple odao = new OrderTableDAOImple();
		System.out.println("Users = " + cdao.getTotalUsers());
		System.out.println("Restaurants = " + rdao.getTotalRestaurants());
		System.out.println("Menus = " + mdao.getTotalMenus());
		System.out.println("Orders = " + odao.getTotalOrders());
		System.out.println("Revenue = " + odao.getTotalRevenue());
		
		req.setAttribute("totalUsers", cdao.getTotalUsers());
		req.setAttribute("totalRestaurants", rdao.getTotalRestaurants());
		req.setAttribute("totalMenus", mdao.getTotalMenus());
		req.setAttribute("totalOrders", odao.getTotalOrders());
		req.setAttribute("totalRevenue", odao.getTotalRevenue());
		req.getRequestDispatcher("admin/dashboard.jsp").forward(req, resp);
	}

}
