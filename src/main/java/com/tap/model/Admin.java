package com.tap.model;

public class Admin {
	private int adminId;
	private String username;
	private String email;
	private String password;
	public Admin() {}
	public Admin(int adminId, String username, String email, String password) {
		this.adminId=adminId;
		this.username=username;
		this.email=email;
		this.password=password;
	}
	
	public Admin(String username, String email, String password) {
		super();
		this.username = username;
		this.email = email;
		this.password = password;
	}

	public int getAdminId() {
		return adminId;
	}
	public String getUsername() {
		return username;
	}
	public String getEmail() {
		return email;
	}
	public String getPassword() {
		return password;
	}
	public void setAdminId(int adminId) {
		this.adminId = adminId;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	

}
