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
import com.tap.DAO.OrderTableDAO;
import com.tap.model.OrderTable;

public class OrderTableDAOImple implements OrderTableDAO{
	private static final String INSERT_QUERY="insert into ordertable (UserId,RestaurantId,Orderdate, TotalAmount, status, PaymentMethod)"
			+ " VALUES(?,?,?,?,?,?)";
	private static final String SELECT_QUERY="select * from ordertable where OrderId=?";
	private static final String SELECT_Q="select * from ordertable where UserId=? ORDER BY Orderdate DESC";
	private static final String SELECT_QUERY_2="select * from ordertable";
	private static final String UPDATE_QUERY="update ordertable set Orderdate=?, TotalAmount=?, status=?, PaymentMethod=?"
			+ " WHERE OrderId=?";
	private static final String DELETE_QUERY="delete from ordertable Where OrderId=?";
	private static final String UPDATE_QUERY_2="UPDATE ordertable"
			+ "SET status=?"
			+ "WHERE OrderId=?";
	private static final String TOTAL_ORDER="select COUNT(*) from ordertable";
	private static final String TOTAL_REVENUE =
	        "SELECT IFNULL(SUM(TotalAmount),0) FROM ordertable";

	@Override
	public int addOrderTable(OrderTable o) {
		int orderId=0;
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY, Statement.RETURN_GENERATED_KEYS);
			pstmt.setInt(1, o.getUserId());
			pstmt.setInt(2, o.getRestaurantId());
			pstmt.setTimestamp(3, o.getOrderDate());
			pstmt.setDouble(4, o.getTotalAmount());
			pstmt.setString(5, o.getStatus());
			pstmt.setString(6, o.getPaymentMethod());
			 pstmt.executeUpdate();
			 ResultSet res = pstmt.getGeneratedKeys();
				while(res.next()) {
					 orderId = res.getInt(1);
				}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return orderId;
	}

	@Override
	public void updateOrderTable(OrderTable o) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setTimestamp(1, o.getOrderDate());
			pstmt.setDouble(2, o.getTotalAmount());
			pstmt.setString(3, o.getStatus());
			pstmt.setString(4, o.getPaymentMethod());
			pstmt.setInt(5, o.getOrderId());
			int i = pstmt.executeUpdate();
			System.out.println(i);
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOrderTable(int id) {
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
	public OrderTable getOrderTable(int id) {
		Connection con = DBConnection.getConnection();
		OrderTable o=null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, id);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				int OrderId = res.getInt("OrderId");
				int UserId = res.getInt("UserId");
				int RestaurantId = res.getInt("RestaurantId");
				Timestamp OrderDate = res.getTimestamp("OrderDate");
				double TotalAmount = res.getDouble("TotalAmount");
				String status = res.getString("status");
				String PaymentMethod = res.getString("PaymentMethod");
				o = new OrderTable(OrderId, UserId, RestaurantId, OrderDate, TotalAmount, status, PaymentMethod);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return o;
	}

	@Override
	public List<OrderTable> getAllOrderTable() {
		Connection con = DBConnection.getConnection();
		List<OrderTable> al = new ArrayList<OrderTable>();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(SELECT_QUERY_2);
			while(res.next()) {
				int OrderId = res.getInt("OrderId");
				int UserId = res.getInt("UserId");
				int RestaurantId = res.getInt("RestaurantId");
				Timestamp OrderDate = res.getTimestamp("OrderDate");
				double TotalAmount = res.getDouble("TotalAmount");
				String status = res.getString("status");
				String PaymentMethod = res.getString("PaymentMethod");
				OrderTable o = new OrderTable(OrderId, UserId, RestaurantId, OrderDate, TotalAmount, status, PaymentMethod);
				al.add(o);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return al;
	}

	@Override
	public List<OrderTable> getOrdersByUserId(int userId){
		OrderTable o=null;
		ArrayList<OrderTable> al = new ArrayList<OrderTable>();
		try {
			Connection con = DBConnection.getConnection();
			PreparedStatement pstmt = con.prepareStatement(SELECT_Q);
			pstmt.setInt(1, userId);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				int OrderId = res.getInt("OrderId");
				int UserId = res.getInt("UserId");
				int RestaurantId = res.getInt("RestaurantId");
				Timestamp OrderDate = res.getTimestamp("OrderDate");
				double TotalAmount = res.getDouble("TotalAmount");
				String status = res.getString("status");
				String PaymentMethod = res.getString("PaymentMethod");
				o = new OrderTable(OrderId, UserId, RestaurantId, OrderDate, TotalAmount, status, PaymentMethod);
				al.add(o);
			}
		}catch (Exception e) {
			e.printStackTrace();
		}
		return al;
	}
	@Override
	public void updateOrderStatus(int orderId, String status) {
			Connection con = DBConnection.getConnection();
			try {
				PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY_2);
				pstmt.setInt(1, orderId);
				pstmt.setString(2, status);
				int i = pstmt.executeUpdate();
				System.out.println(i);
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	}
	@Override
	public int getTotalOrders() {
		Connection con = DBConnection.getConnection();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(TOTAL_ORDER);
			while(res.next()) {
				return res.getInt(1);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return 0;
	}
	@Override
	public double getTotalRevenue() {
		Connection con = DBConnection.getConnection();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(TOTAL_REVENUE);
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
