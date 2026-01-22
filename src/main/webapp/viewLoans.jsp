<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.demo.*" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    List<LoanApplication> loans =
        (List<LoanApplication>) request.getAttribute("loans");
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Loan Applications</title>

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

        .page-header {
            background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
            color: white;
            padding: 25px;
            border-radius: 18px;
        }

        .table-container {
            background: white;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }

        table th, table td {
            vertical-align: middle;
            text-align: center;
        }

        .btn-sm {
            width: 80px;
        }
    </style>
</head>

<body>

<div class="container mt-4">

    <!-- Header -->
    <div class="page-header mb-4">
        <h4>All Loan Applications</h4>
        <p class="mb-0">
            Review applications and approve or reject loans
        </p>
    </div>

    <!-- Table -->
    <div class="table-container">

        <table class="table table-bordered table-hover align-middle">

            <thead class="table-dark">
                <tr>
                    <th>Loan ID</th>
                    <th>Loan Amount</th>
                    <th>Tenure</th>
                    <th>Monthly EMI</th>
                    <th>Total Payable</th>
                    <th>Eligibility</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>

            <%
                for (LoanApplication loan : loans) {
            %>

                <tr>
                    <td><%= loan.getLoanId() %></td>
                    <td>₹ <%= loan.getLoanAmount() %></td>
                    <td><%= loan.getTenure() %> months</td>
                    <td>₹ <%= loan.getMonthlyEmi() %></td>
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

                    <td>
                        <form action="updateLoanStatus" method="post" class="d-flex justify-content-center gap-2">

                            <input type="hidden" name="loanId"
                                   value="<%= loan.getLoanId() %>">

                            <button name="status" value="APPROVED"
                                    class="btn btn-success btn-sm">
                                Approve
                            </button>

                            <button name="status" value="REJECTED"
                                    class="btn btn-danger btn-sm">
                                Reject
                            </button>

                        </form>
                    </td>
                </tr>

            <%
                }
            %>

            </tbody>
        </table>

    </div>

</div>

</body>
</html>
