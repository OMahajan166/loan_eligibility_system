package com.demo;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateLoanStatus")
public class UpdateLoanStatusServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int loadId = Integer.parseInt(req.getParameter("loanId"));
		String status = req.getParameter("status");
		
		AdminLoanDAO dao = new AdminLoanDAO();
		
		dao.updateStatus(loadId, status);
		
		resp.sendRedirect("viewLoans");
	}
	
}
