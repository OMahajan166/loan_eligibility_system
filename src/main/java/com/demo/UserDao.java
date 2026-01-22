package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDao {

	
	public boolean RedisterUser(User user) {
		boolean status = false;
		
		Connection con = DBConnection.getConnection();
		
		
		try {
			PreparedStatement p = con.prepareStatement("insert into users(full_name, email, password, age, monthly_income, job_type) values(?,?,?,?,?,?)");
			p.setString(1, user.getName());
			p.setString(2, user.getEmail());
			p.setString(3, user.getPassword());
			p.setInt(4, user.getAge());
			p.setDouble(5, user.getIncome());
			p.setString(6, user.getJobType());
			
			int i = p.executeUpdate();
			
			if(i > 0) {
				status = true;
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		return status;
	}
	
	
	
	public User login(String email, String password) {
		User user = null;
		
		Connection con = DBConnection.getConnection();
		
		try {
			PreparedStatement p = con.prepareStatement("SELECT * FROM users WHERE email=? AND password=?");
			p.setString(1, email);
			p.setString(2, password);

			ResultSet rs = p.executeQuery();
			
			while(rs.next()) {
				user = new User();
				user.setUserID(rs.getInt(1));
				user.setName(rs.getString(2));
				user.setEmail(rs.getString(3));
				user.setPassword(rs.getString(4));
				user.setAge(rs.getInt(5));
				user.setIncome(rs.getDouble(6));
				user.setJobType(rs.getString(7));
				
			}
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		
		return user;
	}
}
