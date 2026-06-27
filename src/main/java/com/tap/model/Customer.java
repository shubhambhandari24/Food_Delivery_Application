package com.tap.model;

import java.sql.Timestamp;

public class Customer {
	 private int userId;
	 private String name;
	 private String Email_id;
	 private String address;
	 private String password;
	 private String role;
	 private Timestamp createddate;
	 private Timestamp logindate;
	 
	 public Customer( String name, String email_id, String address, String password, String role) {
		super();
		
		this.name = name;
		Email_id = email_id;
		this.address = address;
		this.password = password;
		this.role = role;
	}

	 public Customer(int userId, String name, String email_id, String address, String password, String role,
			Timestamp createddate, Timestamp logindate) {
		super();
		this.userId = userId;
		this.name = name;
		Email_id = email_id;
		this.address = address;
		this.password = password;
		this.role = role;
		this.createddate = createddate;
		this.logindate = logindate;
	 }
	public Customer() {}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail_id() {
		return Email_id;
	}

	public void setEmail_id(String email_id) {
		Email_id = email_id;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public Timestamp getCreateddate() {
		return createddate;
	}

	public void setCreateddate(Timestamp createddate) {
		this.createddate = createddate;
	}

	public Timestamp getLogindate() {
		return logindate;
	}

	public void setLogindate(Timestamp logindate) {
		this.logindate = logindate;
	}

	@Override
	public String toString() {
		return "Customer [userId=" + userId + ", name=" + name + ", Email_id=" + Email_id + ", address=" + address
				+ ", password=" + password + ", role=" + role + ", createddate=" + createddate + ", logindate="
				+ logindate + "]";
	}
	
	
	 
	 
}
