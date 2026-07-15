package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.OrderItemDAOImple;
import com.tap.DAOImple.OrderTableDAOImple;
import com.tap.model.OrderTable;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/EditOrderServlet")
public class EditOrderServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int orderId = Integer.parseInt(req.getParameter("orderId"));
		OrderTableDAOImple odao = new OrderTableDAOImple();
		OrderTable orders = odao.getOrderTable(orderId);
		req.setAttribute("orders", orders);
		req.getRequestDispatcher("admin/editOrder.jsp").forward(req, resp);
	}
}
