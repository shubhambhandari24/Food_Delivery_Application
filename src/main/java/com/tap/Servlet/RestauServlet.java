package com.tap.Servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.comparator.SortByDeliveryTimeAsc;
import com.tap.comparator.SortByNameAZ;
import com.tap.comparator.SortByRatingDesc;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RestaurantServlet")
public class RestauServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDAOimple rdao = new RestaurantDAOimple();

        // Get parameters
        String sort = req.getParameter("sort");
        String cuisine = req.getParameter("cuisine");

        // Fetch all restaurants
        List<Restaurant> allRestaurants = rdao.getAllRestaurant();

        // ==========================
        // Filter by Cuisine
        // ==========================
        if (cuisine != null && !cuisine.isEmpty()) {

            List<Restaurant> filteredRestaurants = new ArrayList<>();

            for (Restaurant restaurant : allRestaurants) {

                if (restaurant.getCulsinetype().equalsIgnoreCase(cuisine)) {
                    filteredRestaurants.add(restaurant);
                }

            }

            allRestaurants = filteredRestaurants;
        }

        // ==========================
        // Sorting
        // ==========================
        if ("rating".equals(sort)) {

            Collections.sort(allRestaurants, new SortByRatingDesc());

        } else if ("delivery".equals(sort)) {

            Collections.sort(allRestaurants, new SortByDeliveryTimeAsc());

        } else if ("name".equals(sort)) {

            Collections.sort(allRestaurants, new SortByNameAZ());

        }

        // Send data to JSP
        req.setAttribute("allRestaurants", allRestaurants);

        RequestDispatcher rd = req.getRequestDispatcher("Restaurants.jsp");
        rd.forward(req, resp);
    }
}