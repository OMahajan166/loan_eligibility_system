package com.demo;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/applyLoan")
public class ApplyLoanServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        double loanAmount = Double.parseDouble(request.getParameter("amount"));
        int tenure = Integer.parseInt(request.getParameter("tenure"));

        // ---------------- ELIGIBILITY ----------------

        boolean eligible = true;

        if (user.getAge() < 21 || user.getAge() > 60)
            eligible = false;

        if (user.getIncome() < 25000)
            eligible = false;

        if (loanAmount > user.getIncome() * 20)
            eligible = false;

        // ---------------- INTEREST ----------------

        double annualRate = 10.0; // default fallback

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement("SELECT interest_rate FROM interest_rates WHERE rate_id = 1");

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                annualRate = rs.getDouble("interest_rate");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        
        
        double monthlyRate = annualRate / 12 / 100;


        // ---------------- EMI ----------------

        double emi = 0;
        double totalAmount = 0;
        double totalInterest = 0;

        if (eligible) {
            emi = loanAmount * monthlyRate *
                    Math.pow(1 + monthlyRate, tenure) /
                    (Math.pow(1 + monthlyRate, tenure) - 1);

            totalAmount = emi * tenure;
            totalInterest = totalAmount - loanAmount;
        }

        try {
            Connection con = DBConnection.getConnection();

            // ---------- INSERT LOAN ----------

            String loanSQL =
                "INSERT INTO loan_applications " +
                "(user_id, loan_amount, tenure_months, interest_rate, eligibility_status, application_status) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement psLoan =
                con.prepareStatement(loanSQL, PreparedStatement.RETURN_GENERATED_KEYS);

            psLoan.setInt(1, user.getUserID());
            psLoan.setDouble(2, loanAmount);
            psLoan.setInt(3, tenure);
            psLoan.setDouble(4, annualRate);
            psLoan.setString(5, eligible ? "ELIGIBLE" : "NOT ELIGIBLE");
            psLoan.setString(6, "PENDING");

            psLoan.executeUpdate();

            // ---------- GET LOAN ID ----------

            ResultSet rs = psLoan.getGeneratedKeys();
            int loanId = 0;

            if (rs.next()) {
                loanId = rs.getInt(1);
            }

            // ---------- INSERT EMI ----------

            if (eligible && loanId > 0) {

                String emiSQL =
                    "INSERT INTO emi_details " +
                    "(loan_id, monthly_emi, total_amount, total_interest) " +
                    "VALUES (?, ?, ?, ?)";

                PreparedStatement psEmi = con.prepareStatement(emiSQL);

                psEmi.setInt(1, loanId);
                psEmi.setDouble(2, emi);
                psEmi.setDouble(3, totalAmount);
                psEmi.setDouble(4, totalInterest);

                psEmi.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // ---------- SEND RESULT ----------

        request.setAttribute("eligible", eligible);
        request.setAttribute("emi", emi);
        request.setAttribute("totalAmount", totalAmount);
        request.setAttribute("totalInterest", totalInterest);
        request.setAttribute("loanAmount", loanAmount);
        request.setAttribute("tenure", tenure);

        try {
            request.getRequestDispatcher("emiResult.jsp")
                   .forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
