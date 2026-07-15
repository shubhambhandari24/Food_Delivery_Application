package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.OrderTableDAOImple;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/DeleteOrderServlet")
public class DeleteOrderServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int orderId = Integer.parseInt(req.getParameter("orderId"));
		OrderTableDAOImple odao = new OrderTableDAOImple();
		odao.deleteOrderTable(orderId);
		resp.sendRedirect("OrderListServlet");
	}

}
