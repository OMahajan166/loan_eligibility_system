package com.demo;


import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/viewLoans")
public class ViewLoansServlet extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		Admin admin = (Admin)session.getAttribute("admin");
		
		if(admin == null) {
			resp.sendRedirect("adminLogin.jsp");
			return;
		}
		
		
		AdminLoanDAO dao = new AdminLoanDAO();
		
		List<LoanApplication> loans = dao.getAllLoans();
		
		req.setAttribute("loans", loans);
		
		try {
            req.getRequestDispatcher("viewLoans.jsp")
                   .forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}
}
