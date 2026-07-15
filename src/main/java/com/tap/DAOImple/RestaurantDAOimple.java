package com.tap.DAOImple;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tao.util.DBConnection;
import com.tap.DAO.RestaurantDAO;
import com.tap.model.Restaurant;

public class RestaurantDAOimple implements RestaurantDAO {

    private static final String INSERT_QUERY = "INSERT INTO restaurant (name, culsinetype, deliverytime, address, rating, isactive, imagepath) VALUES (?, ?, ?, ?, ?, ?, ?)";
    
    private static final String SELECT_QUERY = "SELECT * FROM restaurant WHERE RestaurantId = ?";
    
    private static final String SELECT_QUERY_2 = "SELECT * FROM restaurant";
    
    private static final String UPDATE_QUERY = "UPDATE restaurant SET name = ?, culsinetype = ?, deliverytime = ?, address = ?, rating = ?, isactive = ?, imagepath = ? WHERE RestaurantId = ?";
    
    private static final String DELETE_QUERY = "DELETE FROM restaurant WHERE RestaurantId = ?";
    private static final String COUNT_QUERY="select COUNT(*) from restaurant";

    @Override
    public void addRestaurant(Restaurant r) {
        Connection con = DBConnection.getConnection();
        try {
            PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);
            pstmt.setString(1, r.getName());
            pstmt.setString(2, r.getCulsinetype());
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setDouble(5, r.getRating());
            pstmt.setBoolean(6, r.isActive());
            pstmt.setString(7, r.getImagepath()); 
            int i = pstmt.executeUpdate();
            System.out.println(i);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    @Override
    public int getTotalRestaurants() {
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

    @Override
    public void updateRestaurant(Restaurant r) {
        Connection con = DBConnection.getConnection();
        try {
            PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
            pstmt.setString(1, r.getName());
            pstmt.setString(2, r.getCulsinetype());        
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setDouble(5, r.getRating());
            pstmt.setBoolean(6, r.isActive());             
            pstmt.setString(7, r.getImagepath());          
            pstmt.setInt(8, r.getRestaurantId());         
            int i = pstmt.executeUpdate();
            System.out.println(i);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteRestaurant(int id) {
        Connection con = DBConnection.getConnection();
        try {
            PreparedStatement stmt = con.prepareStatement(DELETE_QUERY);
            stmt.setInt(1, id);
            int i = stmt.executeUpdate();
            System.out.println(i);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Restaurant getRestaurant(int id) {
        Connection con = DBConnection.getConnection();
        Restaurant r = null;
        try {
            PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);
            pstmt.setInt(1, id);
            ResultSet res = pstmt.executeQuery();
            while (res.next()) {
            	int RestaurantId = res.getInt("RestaurantId");
                String name = res.getString("name");
                String Culsinetype = res.getString("Culsinetype");
                int deliverytime = res.getInt("deliverytime");
                String address = res.getString("address");
                double rating = res.getDouble("rating");
                boolean isActive = res.getBoolean("isActive");
                String imagepath = res.getString("imagepath"); 
                 r = new Restaurant(RestaurantId, name, Culsinetype, deliverytime, address, rating, isActive, imagepath);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return r;
    }

    @Override
    public List<Restaurant> getAllRestaurant() {
        Connection con = DBConnection.getConnection();
        List<Restaurant> al = new ArrayList<Restaurant>();
        try {
            Statement stmt = con.createStatement();
            ResultSet res = stmt.executeQuery(SELECT_QUERY_2);
            while (res.next()) {
                int RestaurantId = res.getInt("RestaurantId");
                String name = res.getString("name");
                String culsinetype = res.getString("Culsinetype");
                int deliverytime = res.getInt("deliverytime");
                String address = res.getString("address");
                double rating = res.getDouble("rating");
                boolean isActive = res.getBoolean("isActive");
                String imagepath = res.getString("imagepath"); 
                
                Restaurant r = new Restaurant(RestaurantId, name, culsinetype, deliverytime, address, rating, isActive, imagepath);
                al.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return al;
    }
}
