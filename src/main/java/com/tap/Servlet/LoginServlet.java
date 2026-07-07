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
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        CustomerDAOImple cdao = new CustomerDAOImple();
        Customer customer = cdao.getCustomerByEmail(email);
        HttpSession session = req.getSession();
        if (customer != null) {
            String dbPassword = customer.getPassword();
            if (BCrypt.checkpw(password, dbPassword)) {
                session.setAttribute("customer", customer);
                session.setAttribute("email", email);
                String redirect = (String) session.getAttribute("redirectAfterLogin");
                if (redirect != null) {
                    session.removeAttribute("redirectAfterLogin");
                    resp.sendRedirect(redirect);
                } else {
                    resp.sendRedirect("home");
                }
                return;
            }
        }
        resp.sendRedirect("Login.html");
    }
}