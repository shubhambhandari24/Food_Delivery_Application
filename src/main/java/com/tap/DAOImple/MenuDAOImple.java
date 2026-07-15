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
import com.tap.DAO.MenuDAO;
import com.tap.model.Menu;

public class MenuDAOImple implements MenuDAO{
	private static final String INSERT_QUERY = "INSERT INTO menu (RestaurantId, itemName, price, isAvailable, Category, UpdatedAt, DeletedAt, imagepath)"
			+ " VALUES (?,?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM menu WHERE menuid=?";
	private static final String SELECT_QUERY_2 = "SELECT * FROM menu Where restaurantId=?";
	private static final String UPDATE_QUERY = "UPDATE menu SET RestaurantId=?, itemName=?, price=?, isAvailable=?, Category=?, imagepath=?"
			+ " WHERE menuid=?";
	private static final String DELETE_QUERY = "DELETE FROM menu WHERE menuid=?";
	private static final String GeT_MENU="select * from menu";
	private static final String COUNT_MENU="select COUNT(*) from menu";

	@Override
	public void addMenu(Menu m) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);
			pstmt.setInt(1, m.getRestaurantId());
			pstmt.setString(2, m.getItemName());
			pstmt.setDouble(3, m.getPrice());
			pstmt.setBoolean(4, m.getIsAvailable());
			pstmt.setString(5, m.getCategory());
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
			pstmt.setString(8, m.getImagepath()); 
			int i = pstmt.executeUpdate();
			System.out.println(i);
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void updateMenu(Menu m) {
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setInt(1, m.getRestaurantId());
			pstmt.setString(2, m.getItemName());
			pstmt.setDouble(3, m.getPrice());
			pstmt.setBoolean(4, m.getIsAvailable());
			pstmt.setString(5, m.getCategory());
			pstmt.setString(6, m.getImagepath()); 
			pstmt.setInt(7, m.getMenuId());
			int i = pstmt.executeUpdate();
			System.out.println(i);
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteMenu(int id) {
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
	public Menu getMenu(int id) {
		Connection con = DBConnection.getConnection();
		Menu m=null;
		try {
			PreparedStatement stmt = con.prepareStatement(SELECT_QUERY);
			stmt.setInt(1, id);
			ResultSet res = stmt.executeQuery();
			while(res.next()) {
				int menuid = res.getInt("menuid");
				int RestaurantId = res.getInt("RestaurantId");
				String itemName = res.getString("itemName");
				double price = res.getDouble("price");
				boolean isAvailable = res.getBoolean("isAvailable");
				String Category = res.getString("Category");
				Timestamp UpdatedAt = res.getTimestamp("UpdatedAt");
				Timestamp DeletedAt = res.getTimestamp("DeletedAt");
				String imagepath = res.getString("imagepath"); 
				m = new Menu(menuid, RestaurantId, itemName, price, isAvailable, Category, UpdatedAt, DeletedAt, imagepath);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return m;
	}

	@Override
	public List<Menu> getAllMenu(int id) {
		Connection con = DBConnection.getConnection();
		ArrayList<Menu> al = new ArrayList<Menu>();
		try {
			PreparedStatement stmt = con.prepareStatement(SELECT_QUERY_2);
			stmt.setInt(1, id);
			ResultSet res = stmt.executeQuery();
			while(res.next()) {
				int menuid = res.getInt("menuid");
				int RestaurantId = res.getInt("RestaurantId");
				String itemName = res.getString("itemName");
				double price = res.getDouble("price");
				boolean isAvailable = res.getBoolean("isAvailable");
				String Category = res.getString("Category");
				Timestamp UpdatedAt = res.getTimestamp("UpdatedAt");
				Timestamp DeletedAt = res.getTimestamp("DeletedAt");
				String imagepath = res.getString("imagepath");
				Menu m = new Menu(menuid, RestaurantId, itemName, price, isAvailable, Category, UpdatedAt, DeletedAt, imagepath);
				al.add(m);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return al;

	}
	@Override
	public List<Menu> getAllMenus() {
		ArrayList<Menu> al = new ArrayList<Menu>();
		Menu m=null;
		Connection con = DBConnection.getConnection();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(GeT_MENU);
			while(res.next()) {
				int menuId = res.getInt("menuId");
				int restaurantId = res.getInt("RestaurantId");
				String itemName = res.getString("itemName");
				double price = res.getDouble("price");
				boolean isAvailable = res.getBoolean("isAvailable");
				String Category = res.getString("Category");
				Timestamp UpdatedAt = res.getTimestamp("UpdatedAt");
				Timestamp DeletedAt = res.getTimestamp("DeletedAt");
				String imagepath = res.getString("imagepath");
				m = new Menu(menuId, restaurantId, itemName, price, isAvailable, Category, UpdatedAt, DeletedAt, imagepath);
				al.add(m);

			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return al;
	}
	@Override
	public int getTotalMenus() {
		Connection con = DBConnection.getConnection();
		try {
			Statement stmt = con.createStatement();
			ResultSet res = stmt.executeQuery(COUNT_MENU);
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
