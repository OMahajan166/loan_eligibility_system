package com.demo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AdminLoanDAO {

    // Fetch all loan applications for admin
    public List<LoanApplication> getAllLoans() {

        List<LoanApplication> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql =
                "SELECT la.*, " +
                "ed.monthly_emi, ed.total_amount, ed.total_interest " +
                "FROM loan_applications la " +
                "LEFT JOIN emi_details ed " +
                "ON la.loan_id = ed.loan_id " +
                "ORDER BY la.loan_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                LoanApplication loan = new LoanApplication();

                loan.setLoanId(rs.getInt("loan_id"));
                loan.setLoanAmount(rs.getDouble("loan_amount"));
                loan.setTenure(rs.getInt("tenure_months"));
                loan.setInterestRate(rs.getDouble("interest_rate"));
                loan.setEligibilityStatus(rs.getString("eligibility_status"));
                loan.setApplicationStatus(rs.getString("application_status"));

                loan.setMonthlyEmi(rs.getDouble("monthly_emi"));
                loan.setTotalAmount(rs.getDouble("total_amount"));
                loan.setTotalInterest(rs.getDouble("total_interest"));

                list.add(loan);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Approve or Reject loan
    public void updateStatus(int loanId, String status) {

        try {
            Connection con = DBConnection.getConnection();

            String sql =
                "UPDATE loan_applications " +
                "SET application_status = ? " +
                "WHERE loan_id = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, loanId);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
