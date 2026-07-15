package com.tap.DAO;

import com.tap.model.Restaurant;
import java.util.*;

public interface RestaurantDAO {
	void addRestaurant(Restaurant r);
	void updateRestaurant(Restaurant r);
	void deleteRestaurant(int id);
	Restaurant getRestaurant(int id);
	List<Restaurant>getAllRestaurant();
	int getTotalRestaurants();

}
