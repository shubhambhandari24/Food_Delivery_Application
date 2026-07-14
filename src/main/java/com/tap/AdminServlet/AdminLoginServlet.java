package com.tap.AdminServlet;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DAOImple.AdminDAOImple;
import com.tap.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			String email = req.getParameter("email");
			String password = req.getParameter("password");
			AdminDAOImple adao = new AdminDAOImple();
			Admin admin = adao.getAdminByEmail(email);
			HttpSession session = req.getSession();
			if(admin!=null) {
				String Dbpassword = admin.getPassword();
				if(BCrypt.checkpw(password, Dbpassword)) {
					session.setAttribute("admin", admin);
					session.setAttribute("adminEmail", email);
					resp.sendRedirect("admin/dashboard.jsp");
					return;
				}
			}
			resp.sendRedirect("admin/login.jsp");
			
	}
}
