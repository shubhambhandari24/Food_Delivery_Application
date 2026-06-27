package com.tap.Servlet;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DAOImple.CustomerDAOImple;
import com.tap.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/SignUp")
public class SignUp extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");
		String Email_id = req.getParameter("email");
		String address = req.getParameter("address");
		String password = req.getParameter("password");
		String role = req.getParameter("role");
		String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(12));
		Customer c = new Customer(name, Email_id, address, hashpw, role);
		CustomerDAOImple cdao = new CustomerDAOImple();
		int res = cdao.addCustomer(c);
		if(res==1) {
			resp.sendRedirect("Login.html");
		}else {
			resp.sendRedirect("Signup.html");
		}
		
	}

}
