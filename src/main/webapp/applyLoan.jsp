<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="com.demo.User" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Apply Loan</title>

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

        .loan-card {
            max-width: 520px;
            margin: auto;
            border-radius: 20px;
        }

        .loan-header {
            background: linear-gradient(to right, #003973, #005aa7);
            color: white;
            border-radius: 20px 20px 0 0;
            padding: 25px;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="card loan-card shadow-lg">

        <div class="loan-header">
            <h4>🏦 Apply for Loan</h4>
            <p class="mb-0">Enter loan details to check eligibility</p>
        </div>

        <div class="card-body p-4">

            <form action="applyLoan" method="post">

                <div class="mb-3">
                    <label class="form-label fw-semibold">
                        Loan Amount (₹)
                    </label>
                    <input type="number"
                           name="amount"
                           class="form-control"
                           placeholder="Enter loan amount"
                           required>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">
                        Tenure (Months)
                    </label>
                    <input type="number"
                           name="tenure"
                           class="form-control"
                           placeholder="Enter tenure in months"
                           required>
                </div>

                <button class="btn btn-primary w-100 py-2">
                    <i class="bi bi-calculator-fill"></i>
                    Check Eligibility & EMI
                </button>

            </form>

        </div>

    </div>

</div>

</body>
</html>
