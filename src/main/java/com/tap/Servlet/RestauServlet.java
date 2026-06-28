package com.tap.Servlet;

import java.io.IOException;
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
        List<Restaurant> allRestaurants = rdao.getAllRestaurant();
        String sort = req.getParameter("sort");
        if (sort != null) {
            switch (sort) {
                case "rating":
                    Collections.sort(allRestaurants, new SortByRatingDesc());
                    break;
                case "delivery":
                    Collections.sort(allRestaurants, new SortByDeliveryTimeAsc());
                    break;
                case "name":
                    Collections.sort(allRestaurants, new SortByNameAZ());
                    break;
            }
        }

        req.setAttribute("allRestaurants", allRestaurants);

        RequestDispatcher rd = req.getRequestDispatcher("Restaurants.jsp");
        rd.forward(req, resp);
    }
}
