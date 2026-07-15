package com.tap.DAOImple;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tao.util.DBConnection;
import com.tap.DAO.CustomerDAO;
import com.tap.model.*;

public class CustomerDAOImple implements CustomerDAO{
	private static final String INSERT_QUERY="insert into customer (name, Email_Id, address, password, role, logindate)"
			+ "values(?,?,?,?,?,?)";
	private static final String UPDATE_QUERY="update  customer set name=?, Email_Id=?, address=?, password=?, role=?, logindate=?"
			+ " WHERE userId= ?";
	private static final String SELECT_QUERY="select * from customer "
			+ " WHERE userId=?";
	private static final String SELECT_QUERY_3="select * from customer "
			+ " WHERE Email_id=?";
	private static final String SELECT_QUERY_2="select * from customer";
	private static final String DELETE_QUERY="delete from customer where userId=?";
	private static final String COUNT_QUERY="select count(*) from customer";


	@Override
	public int addCustomer(Customer c) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);
			pstmt.setString(1, c.getName());
			pstmt.setString(2, c.getEmail_id());
			pstmt.setString(3, c.getAddress());
			pstmt.setString(4, c.getPassword());
			pstmt.setString(5, c.getRole());
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			int i = pstmt.executeUpdate();
			return i;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return 0;
	}

	@Override
	public void updateCustomer(Customer c) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setString(1, c.getName());
			pstmt.setString(2, c.getEmail_id());
			pstmt.setString(3, c.getAddress());
			pstmt.setString(4, c.getPassword());
			pstmt.setString(5, c.getRole());
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			pstmt.setInt(7, c.getUserId());
			int i = pstmt.executeUpdate();
			System.out.println(i);
		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	@Override
	public void deleteCustomer(int id) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);
			pstmt.setInt(1, id);
			int i = pstmt.executeUpdate();
			System.out.println(i);
		} catch (SQLException e) {
			e.printStackTrace();
		}


	}

	@Override
	public Customer getCustomer(int id) {
		Connection con = DBConnection.getConnection();
		Customer c=null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, id);

			ResultSet res = pstmt.executeQuery();

			while(res.next()) {
				int userId = res.getInt("userId");
				String name = res.getString("name");
				String Email_Id = res.getString("Email_Id");
				String address = res.getString("address");
				String password = res.getString("password");
				String role = res.getString("role");
				Timestamp createddate = res.getTimestamp("createddate");
				Timestamp logindate = res.getTimestamp("logindate");
				c = new Customer(userId, name, Email_Id, address, password, role, createddate, logindate);

			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		// TODO Auto-generated method stub
		return c;
	}
	@Override
	public Customer getCustomerByEmail(String email) {
		Connection con = DBConnection.getConnection();
		Customer c=null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY_3);
			pstmt.setString(1, email);

			ResultSet res = pstmt.executeQuery();

			while(res.next()) {
				int userId = res.getInt("userId");
				String name = res.getString("name");
				String Email_Id = res.getString("Email_Id");
				String address = res.getString("address");
				String password = res.getString("password");
				String role = res.getString("role");
				Timestamp createddate = res.getTimestamp("createddate");
				Timestamp logindate = res.getTimestamp("logindate");
				c = new Customer(userId, name, Email_Id, address, password, role, createddate, logindate);

			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		// TODO Auto-generated method stub
		return c;
	}

	@Override
	public List<Customer> getAllCustomer() {
		Connection con = DBConnection.getConnection();
		ArrayList<Customer> al = new ArrayList<Customer>();
		Customer c=null;
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(SELECT_QUERY_2);
			while(res.next()) {
				int userId = res.getInt("userId");
				String name = res.getString("name");
				String Email_Id = res.getString("Email_Id");
				String address = res.getString("address");
				String password = res.getString("password");
				String role = res.getString("role");
				Timestamp createddate = res.getTimestamp("createddate");
				Timestamp logindate = res.getTimestamp("logindate");
				c = new Customer(userId, name, Email_Id, address, password, role, createddate, logindate);
				al.add(c);


			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return al;
	}
	@Override
	public int getTotalUsers() {
		Connection con = DBConnection.getConnection();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(COUNT_QUERY);
			while(res.next()) {
				return res.getInt(1);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return 0;	
	}

}