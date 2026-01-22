package com.demo;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/testjdbc")
public class TestJDBCServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Connection con = DBConnection.getConnection();
		
		PrintWriter out = resp.getWriter();
		
		if(con == null) {
			out.print("COnnection Falied...");
			resp.sendRedirect("index.html");
		}else {
			out.print("Connection Successfull...");
		}
	}
}
