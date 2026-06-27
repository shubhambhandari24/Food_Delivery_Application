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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        
        CustomerDAOImple cdao = new CustomerDAOImple();
        Customer customer = cdao.getCustomerByEmail(email);

        HttpSession session = req.getSession();

        // FIX 1: Verify the customer actually exists in the DB to avoid NullPointerException
        if (customer != null) {
            String dbPassword = customer.getPassword();

            // Verify the encrypted password match
            if (BCrypt.checkpw(password, dbPassword)) {
                
                // FIX 2: Store the entire Customer object under the key "user" 
                // so CheckOutServlet can access customer.getUserId() successfully!
                session.setAttribute("user", customer);
                session.setAttribute("email", email); 
                
                resp.sendRedirect("home");
                return; // Stop processing further
            }
        }
        
        // If customer is null or password verification fails, drop back to login
        resp.sendRedirect("Login.html");
    }
}