package com.tap.Testing;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;
import java.util.Scanner;

import com.tao.util.DBConnection;
import com.tap.DAOImple.MenuDAOImple;
import com.tap.model.Menu;

public class menu_test {
	
	public static void main(String[] args) {
		try (Connection con = DBConnection.getConnection()) {
		} catch (SQLException e) {
			
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		Scanner scan = new Scanner(System.in);
		String choice=null;
		do {
			System.out.println("Enter the restaurant Id: ");
			int RestaurantId = scan.nextInt();
			System.out.println("Enter the itemName: ");
			String itemName = scan.next();
			scan.nextLine();
			System.out.println("Enter the price: ");
			double price = scan.nextDouble();
			System.out.println("Enter the availability: ");
			boolean isAvailable = scan.nextBoolean();
			System.out.println("Enter the category: ");
			String category = scan.next();
			Menu m = new Menu( RestaurantId, itemName, price, isAvailable, category);
			MenuDAOImple mdao = new MenuDAOImple();
			mdao.addMenu(m);
			System.out.println("Do you want to add more menu: (YES/NO)");
			choice =scan.next();
		}while(choice.equalsIgnoreCase("yes"));
//				SELECT_QUERY
//		System.out.println("Enter the menuId: ");
//		int menuid = scan.nextInt();
//		MenuDAOImple mdao = new MenuDAOImple();
//		Menu m = mdao.getMenu(menuid);
//		System.out.println(m);
//				SELECT_ALL_2
//		MenuDAOImple mdao = new MenuDAOImple();
//		List<Menu> allMenus = mdao.getAllMenu();
//		for(Menu menu:allMenus) {
//			System.out.println(menu);
//		}
//				UPDATE_QUERY
//		System.out.println("Enter the menuid");
//		int menuid = scan.nextInt();
//		MenuDAOImple mdao = new MenuDAOImple();
//		Menu m = mdao.getMenu(menuid);
//		System.out.println(m);
//		m.setItemName("dusNumberBiryani");
//		System.out.println(m);
//		DELETE_QUERY
		System.out.println("Enter the menuid: ");
		int menuid = scan.nextInt();
		MenuDAOImple mdao = new MenuDAOImple();
		mdao.deleteMenu(menuid);
		
		
	}
}
