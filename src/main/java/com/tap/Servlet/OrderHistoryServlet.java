package com.tap.Servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImple.OrderTableDAOImple;
import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Customer;
import com.tap.model.OrderTable;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrderHistoryServlet")
public class OrderHistoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Customer customer =
                (Customer) session.getAttribute("customer");

        if(customer==null) {

            resp.sendRedirect("Login.html");
            return;
        }

        OrderTableDAOImple dao =
                new OrderTableDAOImple();
        RestaurantDAOimple restaurantDAO = new RestaurantDAOimple();

       
        List<OrderTable> orders =
                dao.getOrdersByUserId(customer.getUserId());
        System.out.println("User ID = " + customer.getUserId());
        System.out.println("Orders = " + orders);
        System.out.println("Orders Size = " + orders.size());
       


        req.setAttribute("orders", orders);

        RequestDispatcher rd =
                req.getRequestDispatcher("OrderHistory.jsp");
                rd.forward(req, resp);
    }
}