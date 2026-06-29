package com.tap.Servlet;


import java.io.IOException;

import com.tap.DAO.CustomerDAO;
import com.tap.DAOImple.CustomerDAOImple;
import com.tap.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Customer customer = (Customer) session.getAttribute("customer");

        if(customer == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        customer.setName(req.getParameter("name"));
        customer.setEmail_id(req.getParameter("email"));
        customer.setAddress(req.getParameter("address"));
        customer.setPassword(req.getParameter("password"));

        CustomerDAO dao = new CustomerDAOImple();

        dao.updateCustomer(customer);

        session.setAttribute("customer", customer);

        resp.sendRedirect("Profile.jsp");
    }
}