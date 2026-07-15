package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.MenuDAOImple;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/DeleteMenuServlet")
public class DeleteMenuServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int menuId = Integer.parseInt(req.getParameter("id"));
		MenuDAOImple mdao = new MenuDAOImple();
		mdao.deleteMenu(menuId);
		resp.sendRedirect("MenuListServlet");
	}

}
