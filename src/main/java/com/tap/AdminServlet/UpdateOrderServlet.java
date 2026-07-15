package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.OrderTableDAOImple;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/UpdateOrderServlet")
public class UpdateOrderServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int orderId =Integer.parseInt( req.getParameter("orderId"));
		String status = req.getParameter("status");
		OrderTableDAOImple odao = new OrderTableDAOImple();
		odao.updateOrderStatus(orderId, status);
		resp.sendRedirect("OrderListServlet");
	}
}
