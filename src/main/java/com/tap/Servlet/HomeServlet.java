package com.tap.Servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Create DAO object
        RestaurantDAOimple dao = new RestaurantDAOimple();

        // Fetch all restaurants
        List<Restaurant> allRestaurants = dao.getAllRestaurant();

        // Send list to JSP
        req.setAttribute("allRestaurants", allRestaurants);

        // Open home.jsp
        RequestDispatcher rd = req.getRequestDispatcher("home.jsp");
        rd.forward(req, resp);
    }
}