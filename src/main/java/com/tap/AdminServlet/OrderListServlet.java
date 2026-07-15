package com.tap.AdminServlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImple.OrderTableDAOImple;
import com.tap.model.OrderTable;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/OrderListServlet")
public class OrderListServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		OrderTableDAOImple odao = new OrderTableDAOImple();
		List<OrderTable> orders = odao.getAllOrderTable();
		req.setAttribute("orders", orders);
		req.getRequestDispatcher("admin/orders.jsp").forward(req, resp);
	}

}
