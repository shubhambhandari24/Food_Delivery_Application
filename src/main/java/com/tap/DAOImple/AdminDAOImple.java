package com.tap.DAOImple;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.tao.util.DBConnection;
import com.tap.DAO.AdminDAO;
import com.tap.model.Admin;

public class AdminDAOImple implements AdminDAO{
	private static final String get_Admin="select * from Admin "
			+ " WHERE email=?";
	@Override
	public Admin getAdminByEmail(String email) {
		Admin admin=null;
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = con.prepareStatement(get_Admin);
			pstmt.setString(1, email);
			ResultSet res = pstmt.executeQuery();
			while(res.next()) {
				admin  = new Admin();
				admin.setAdminId(res.getInt("adminId"));
				admin.setUsername(res.getString("username"));
				admin.setEmail(res.getString("email"));
				admin.setPassword(res.getString("password"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return admin;
		
	}
}
