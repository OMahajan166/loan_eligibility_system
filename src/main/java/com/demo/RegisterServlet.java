package com.demo;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/register")
public class RegisterServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		int age = Integer.parseInt(req.getParameter("age"));
		double income = Double.parseDouble(req.getParameter("income"));
		String jobType = req.getParameter("jobType");
		
		User user = new User();
		
		user.setName(name);
		user.setEmail(email);
		user.setPassword(password);
		user.setAge(age);
		user.setIncome(income);
		user.setJobType(jobType);
		
		UserDao dao = new UserDao();
		boolean status = dao.RedisterUser(user);
		
		if(status) {
			resp.sendRedirect("login.jsp");
		}else {
			resp.sendRedirect("register.jsp?error=1");
		}
		
	}
}
