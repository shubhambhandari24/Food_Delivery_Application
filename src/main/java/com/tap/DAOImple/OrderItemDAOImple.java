package com.tap.DAOImple;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tao.util.DBConnection;
import com.tap.DAO.OrderItemDAO;
import com.tap.model.OrderItem;

public class OrderItemDAOImple implements OrderItemDAO{
	private static final String INSERT_QUERY="insert into orderitem (orderId, menuId, Quantity, itemTotal)"
			+ " VALUES(?,?,?,?)";
	private static final String SELECT_QUERY="select * from orderitem where orderitemId=?";
	private static final String SELECT_QUERY_2="select * from orderitem";
	private static final String UPDATE_QUERY="update orderitem set Quantity=?, itemTotal=?"
			+ " WHERE orderitemId=?";
	private static final String DELETE_QUERY="delete from orderitem where orderitemId=?";
	@Override
	public void addOrderItem(OrderItem i) {
		int orderId=0;
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);
			pstmt.setInt(1, i.getOrderId());
			pstmt.setInt(2, i.getMenuId());
			pstmt.setInt(3, i.getQuantity());
			pstmt.setDouble(4, i.getItemTotal());
			pstmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public void updateOrderItem(OrderItem i) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setInt(1, i.getOrderitemId());
			int m = pstmt.executeUpdate();
			System.out.println(m);
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOrderItem(int id) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);
			pstmt.setInt(1, id);
			int m = pstmt.executeUpdate();
			System.out.println(m);
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public OrderItem getOrderItem(int id) {
		Connection con = DBConnection.getConnection();
		OrderItem o=null;
		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
			pstmt.setInt(1, id);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				int orderId = res.getInt("orderId");
				int menuId = res.getInt("menuId");
				int Quantity = res.getInt("Quantity");
				double itemTotal = res.getDouble("itemTotal");
				o = new OrderItem(orderId, menuId, Quantity, itemTotal);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return o;
	}

	@Override
	public List<OrderItem> getAllOrderItem() {
		Connection con = DBConnection.getConnection();
		OrderItem o=null;
		List<OrderItem> al = new ArrayList<OrderItem>();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(SELECT_QUERY_2);
			while(res.next()) {
				int orderId = res.getInt("orderId");
				int menuId = res.getInt("menuId");
				int Quantity = res.getInt("Quantity");
				double itemTotal = res.getDouble("itemTotal");
				o = new OrderItem(orderId, menuId, Quantity, itemTotal);
				al.add(o);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return al;
	}

}
