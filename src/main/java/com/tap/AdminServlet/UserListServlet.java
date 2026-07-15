package com.tap.AdminServlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImple.CustomerDAOImple;
import com.tap.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/UserListServlet")
public class UserListServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		CustomerDAOImple cdao = new CustomerDAOImple();
		List<Customer> customers = cdao.getAllCustomer();
		req.setAttribute("customers", customers);
		req.getRequestDispatcher("admin/users.jsp").forward(req, resp);
	}
}
