package com.tap.DAO;

import java.util.*;

import com.tap.model.Customer;
public interface CustomerDAO {
	int addCustomer(Customer c);
	void updateCustomer(Customer c);
	void deleteCustomer(int id);
	Customer getCustomer(int id);
	Customer getCustomerByEmail(String email);
	List<Customer>getAllCustomer();
	int getTotalUsers();
}
