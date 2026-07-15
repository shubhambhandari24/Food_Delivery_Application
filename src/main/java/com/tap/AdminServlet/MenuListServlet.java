	package com.tap.AdminServlet;
	
	import java.io.IOException;
	import java.util.List;
	
	import com.tap.DAOImple.MenuDAOImple;
	import com.tap.model.Menu;
	
	import jakarta.servlet.ServletException;
	import jakarta.servlet.annotation.WebServlet;
	import jakarta.servlet.http.HttpServlet;
	import jakarta.servlet.http.HttpServletRequest;
	import jakarta.servlet.http.HttpServletResponse;
	@WebServlet("/MenuListServlet")
	public class MenuListServlet extends HttpServlet{
		@Override
		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			MenuDAOImple mdao = new MenuDAOImple();
			List<Menu> allMenus = mdao.getAllMenus();
			req.setAttribute("menus", allMenus);
			req.getRequestDispatcher("admin/menu.jsp").forward(req, resp);
		}
	}
