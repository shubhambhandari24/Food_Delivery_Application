package com.tap.Testing;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.Scanner;

import com.tao.util.DBConnection;
import com.tap.DAOImple.OrderItemDAOImple;
import com.tap.model.OrderItem;

public class OrderItem_Test {

	public static void main(String[] args) {
		try (Connection con = DBConnection.getConnection()) {
		} catch (SQLException e) {
			
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
//		String choice=null;
//		do {
			Scanner scan = new Scanner(System.in);
////			INSERT_QUERY
//			System.out.println("Enter the orderId: ");
//			int orderId = scan.nextInt();
//			System.out.println("Enter the menuID: ");
//			int menuId = scan.nextInt();
//			System.out.println("Enter the quantity: ");
//			int Quantity = scan.nextInt();
//			System.out.println("Enter the itemTottal: ");
//			double itemTotal = scan.nextDouble();
//			OrderItem o = new OrderItem(orderId, menuId, Quantity, itemTotal);
//			OrderItemDAOImple odao = new OrderItemDAOImple();
//			odao.addOrderItem(o);
//			System.out.println("Do you want to add more details: (YES/NO)");
//			choice=scan.next();
//		}while(choice.equalsIgnoreCase("yes"));
//		SELECT_QUERYY_1
//		System.out.println("Enter the orderitemId");
//		int orderitemId = scan.nextInt();
//		OrderItemDAOImple odao = new OrderItemDAOImple();
//		OrderItem o = odao.getOrderItem(orderitemId);
//		System.out.println(o);
//			SELECT_QUERY_2
//			OrderItemDAOImple odao = new OrderItemDAOImple();
//			List<OrderItem> items = odao.getAllOrderItem();
//			for(OrderItem item:items) {
//				System.out.println(item);
//			}
//				UPDATE_QUERY
//			System.out.println("Enter the itemOrderid: ");
//			int orderitemId = scan.nextInt();
//			OrderItemDAOImple odao = new OrderItemDAOImple();
//			OrderItem o = odao.getOrderItem(orderitemId);
//			System.out.println(o);
//			o.setItemTotal(450.00);
//			System.out.println(o);
//				DELETE_QUERY
			OrderItemDAOImple odao = new OrderItemDAOImple();
			odao.deleteOrderItem(1);
	}

}
