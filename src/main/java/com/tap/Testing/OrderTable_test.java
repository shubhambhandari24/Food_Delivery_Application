package com.tap.Testing;

import java.awt.Choice;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.Iterator;
import java.util.List;
import java.util.Scanner;

import com.tao.util.DBConnection;
import com.tap.DAOImple.OrderTableDAOImple;
import com.tap.model.Customer;
import com.tap.model.OrderTable;

public class OrderTable_test {
	public static void main(String[] args) {
		try (Connection con = DBConnection.getConnection()) {
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
//		String choice=null;
////			INSERT_QUERY
//		do {
//			
			Scanner scan = new Scanner(System.in);
//			System.out.println("Enter the userid: ");
//			int UserId = scan.nextInt();
//			System.out.println("Enter the restaurantId: ");
//			int RestaurantId = scan.nextInt();
//			System.out.println("Enter the totalAmount: ");
//			double TotalAmount = scan.nextDouble();
//			System.out.println("Enter the Status: ");
//			String status = scan.next();
//			scan.nextLine();
//			System.out.println("Enter the PaymentMethod: ");
//			String PaymentMethod = scan.nextLine();
//			OrderTable o = new OrderTable(UserId, RestaurantId, new Timestamp(System.currentTimeMillis()), TotalAmount, status, PaymentMethod);
//			OrderTableDAOImple odao = new OrderTableDAOImple();
//			odao.addOrderTable(o);
//			System.out.println("Do you want to add more order: (Yes/No)");
//			choice=scan.next();
//		}while(choice.equalsIgnoreCase("yes"));
//				SELECT_QUERY_1
//		System.out.println("Enter the OrderId");
//		int OrderId = scan.nextInt();
//		OrderTableDAOImple odao = new OrderTableDAOImple();
//		OrderTable o = odao.getOrderTable(OrderId);
//		System.out.println(o);
//			SELECT_QUERY_2
////			OrderTableDAOImple odao = new OrderTableDAOImple();
////			List<OrderTable> allOrderTables = odao.getAllOrderTable();
////			
////			for(OrderTable order:allOrderTables) {
////				System.out.println(order);
//			}
//			UPDATE_QUERY
//			System.out.println("Enter the OrderId: ");
//			int OrderId = scan.nextInt();
//			OrderTableDAOImple odao = new OrderTableDAOImple();	
//			OrderTable o = odao.getOrderTable(OrderId);
//			System.out.println(o);
//			o.setStatus("Cancelled");
//			System.out.println(o);
//					DELETE_QUERY
//			OrderTableDAOImple odao = new OrderTableDAOImple();
//			odao.deleteOrderTable(3);
//			Customer customer = new Customer();
//			System.out.println("Customer ID"+customer.getUserId());
////			System.out.println("Restaurant ID : " + restaurantId);
//			System.out.println("Total Amount : " + totalAmount);
//			System.out.println("Payment : " + payment);
	}

}
