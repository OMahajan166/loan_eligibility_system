package com.demo;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        // get existing session
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        // get updated values from form
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        double income = Double.parseDouble(request.getParameter("income"));
        String jobType = request.getParameter("jobType");

        try {
            Connection con = DBConnection.getConnection();

            // ✅ CORRECT COLUMN NAMES
            String sql =
                "UPDATE users SET full_name=?, age=?, monthly_income=?, job_type=? WHERE user_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setInt(2, age);
            ps.setDouble(3, income);
            ps.setString(4, jobType);
            ps.setInt(5, user.getUserID());

            ps.executeUpdate();

            // ✅ update session object also
            user.setName(name);
            user.setAge(age);
            user.setIncome(income);
            user.setJobType(jobType);

            session.setAttribute("user", user);

        } catch (Exception e) {
            e.printStackTrace();
        }

        // redirect back to profile page
        response.sendRedirect("profile.jsp");
    }
}
