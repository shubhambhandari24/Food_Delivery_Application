package com.tap.AdminServlet;

import java.io.IOException;

import com.tap.DAOImple.CustomerDAOImple;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet{
@Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	int userId = Integer.parseInt(req.getParameter("userId"));
	CustomerDAOImple cdao = new CustomerDAOImple();
	cdao.deleteCustomer(userId);
	resp.sendRedirect("UserListServlet");
}
}
