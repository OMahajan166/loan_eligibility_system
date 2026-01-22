package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO {
	
	public Admin login(String username, String password) {
		Admin admin = null;
		
		Connection con = DBConnection.getConnection();
		
		try {
			PreparedStatement p = con.prepareStatement("select * from admin where username = ? and password = ?");
			p.setString(1, username);
			p.setString(2, password);
			
			ResultSet rs = p.executeQuery();
			if(rs.next()) {
				admin = new Admin();
				admin.setAdminId(rs.getInt(1));
				admin.setUsername(rs.getString(2));
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return admin;
	}
}
