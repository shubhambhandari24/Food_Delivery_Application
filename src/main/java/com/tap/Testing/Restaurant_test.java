package com.tap.Testing;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.Scanner;

import com.tao.util.DBConnection;
import com.tap.DAOImple.RestaurantDAOimple;
import com.tap.model.Restaurant;

public class Restaurant_test {

	public static void main(String[] args) {
		Scanner scan = new Scanner(System.in);
		try (Connection con = DBConnection.getConnection()) {
		} catch (SQLException e) {
			
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
//			INSERT_QUERY:
		String choice =null;
		do {
			System.out.println("Enter the resaturant name: ");
			String name = scan.next();
			scan.nextLine();
			System.out.println("Enter the Culsinetype: ");
			String culsinetype = scan.next();
			scan.nextLine();
			System.out.println("Enter the Deliverytime");
			int deliverytime = scan.nextInt();
			System.out.println("Entert the address: ");
			String address = scan.next();
			System.out.println("Enter the ratings: ");
			double rating = scan.nextDouble();
			System.out.println("Enter is active");
			boolean isActive = scan.nextBoolean();
			Restaurant r = new Restaurant(name, culsinetype, deliverytime, address, rating, isActive);
			RestaurantDAOimple rdao = new RestaurantDAOimple();
			rdao.addRestaurant(r);
			System.out.println("Do you want to add more resaturant Data: (YES/NO)");
			choice=scan.next();
		}while(choice.equalsIgnoreCase("yes"));
//				SELECT_QUERY
//		System.out.println("Enter the restaurant id: ");
//		int RestaurantId = scan.nextInt();
//		RestaurantDAOimple rdao = new RestaurantDAOimple();
//		Restaurant r = rdao.getRestaurant(RestaurantId);
//		System.out.println(r);
//		SELECT_QUERY_2
//		RestaurantDAOimple rdao = new RestaurantDAOimple();
//		List<Restaurant> allRestaurant = rdao.getAllRestaurant();
//		for(Restaurant restaurant:allRestaurant) {
//			System.out.println(restaurant);
//		}
//			UPDATE_QUERY
//		System.out.println("Enter the res id: ");
//		int RestaurantId = scan.nextInt();
//		RestaurantDAOimple rdao = new RestaurantDAOimple();
//		Restaurant r = rdao.getRestaurant(RestaurantId);
//		System.out.println(r);
//		r.setAddress("Raichur");
//		System.out.println(r);
//			DELETE_QUERY
//		RestaurantDAOimple rdao = new RestaurantDAOimple();
//		rdao.deleteRestaurant(2);
	}

}
