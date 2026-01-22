<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.demo.*" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<LoanApplication> loans =
        (List<LoanApplication>) request.getAttribute("loans");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Loan Status</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
          rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }

        .status-header {
            background: linear-gradient(to right, #141e30, #243b55);
            color: white;
            padding: 25px;
            border-radius: 20px;
        }

        table th, table td {
            vertical-align: middle;
            text-align: center;
        }

        .table-container {
            background: white;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }
    </style>
</head>

<body>

<div class="container mt-4">

    <!-- Header -->
    <div class="status-header mb-4">
        <h4>My Loan Applications</h4>
        <p class="mb-0">
            View EMI details, eligibility and approval status
        </p>
    </div>

    <!-- Table -->
    <div class="table-container">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">
                <tr>
                    <th>Loan Amount</th>
                    <th>Tenure</th>
                    <th>Monthly EMI</th>
                    <th>Total Interest</th>
                    <th>Total Payable</th>
                    <th>Eligibility</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>

            <%
                if (loans != null && loans.size() > 0) {
                    for (LoanApplication loan : loans) {
            %>

                <tr>
                    <td>₹ <%= loan.getLoanAmount() %></td>
                    <td><%= loan.getTenure() %> months</td>
                    <td>₹ <%= loan.getMonthlyEmi() %></td>
                    <td>₹ <%= loan.getTotalInterest() %></td>
                    <td>₹ <%= loan.getTotalAmount() %></td>
                    <td>
                        <span class="badge bg-info">
                            <%= loan.getEligibilityStatus() %>
                        </span>
                    </td>
                    <td>
                        <span class="badge 
                        <%= loan.getApplicationStatus().equals("APPROVED") ? "bg-success" :
                            loan.getApplicationStatus().equals("REJECTED") ? "bg-danger" :
                            "bg-warning text-dark" %>">
                            <%= loan.getApplicationStatus() %>
                        </span>
                    </td>
                </tr>

            <%
                    }
                } else {
            %>

                <tr>
                    <td colspan="7" class="text-center text-muted">
                        No loan applications found
                    </td>
                </tr>

            <% } %>

            </tbody>
        </table>

        <div class="text-end">
            <a href="dashboard.jsp" class="btn btn-primary">
                ← Back to Dashboard
            </a>
        </div>

    </div>

</div>

</body>
</html>
