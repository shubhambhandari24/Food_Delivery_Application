package com.tap.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.tap.DAOImple.MenuDAOImple;
import com.tap.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet{
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	Integer restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
	MenuDAOImple mdao = new MenuDAOImple();
	List<Menu> allMenus = mdao.getAllMenu(restaurantId);
	for (Menu menu : allMenus) {
		
		System.out.println(menu);
	}
	req.setAttribute("allMenus", allMenus);
	RequestDispatcher rd = req.getRequestDispatcher("Menu.jsp");
	rd.forward(req, resp);
}
}
