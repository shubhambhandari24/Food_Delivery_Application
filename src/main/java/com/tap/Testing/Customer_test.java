package com.tap.Testing;

import java.util.Scanner;

import com.tap.DAOImple.CustomerDAOImple;
import com.tap.model.Customer;

public class Customer_test {

	public static void main(String[] args) {
//					db-connection Check
//		try (Connection con = DBConnection.getConnection()) {
//		} catch (SQLException e) {
//			// TODO Auto-generated catch block
//			e.printStackTrace();
//		}
//		System.out.println("Connection is establish");
		Scanner scan= new Scanner(System.in);
	String choice=null;
		
		
//					Insert querty
	do {
		System.out.println("Enter the userName: ");
		String name = scan.next();
		System.out.println("Enter the usermail: ");
		String Email_Id = scan.next();
		System.out.println("Enter the userAddress: ");
		String address = scan.next();
		System.out.println("Enter the userpassword: ");
		String password = scan.next();
		System.out.println("Enter the role: ");
		String role = scan.next();
		Customer c = new Customer(name, Email_Id, address, password, role);
		CustomerDAOImple cdao = new CustomerDAOImple();
		cdao.addCustomer(c);
		System.out.println("Do you want to add more user (YES/NO)");
		choice=scan.next();
	}while(choice.equalsIgnoreCase("yes"));
		
		
		
//					select query by id
//		System.out.println("Enter the userid: ");
//		int userId = scan.nextInt();
//		CustomerDAOImple cdao = new CustomerDAOImple();
//		Customer c=cdao.getCustomer(userId);
		
//		System.out.println(c);
		
		
		
//					select query
//		CustomerDAOImple cdao1 = new CustomerDAOImple();
//		List<Customer> customers = cdao1.getAllCustomer();
//		for(Customer customer:customers) {
//			System.out.println(customer);
//		}
//				update query
//		System.out.println("Enter the user id: ");
//		int user_Id = scan.nextInt();
//		CustomerDAOImple cdao = new CustomerDAOImple();
//		Customer c = cdao.getCustomer(user_Id);
//		System.out.println(c);
//		c.setAddress("Banashankari");
//		cdao.updateCustomer(c);
//		System.out.println(c);
//		Delete Query
		
//		CustomerDAOImple cdao = new CustomerDAOImple();
//		cdao.deleteCustomer(1);
	scan.close();
		
		
		
		
			
		
	}

}
