<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.demo.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>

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

        .dashboard-header {
            background: linear-gradient(to right, #1e3c72, #2a5298);
            color: white;
            padding: 30px;
            border-radius: 20px;
        }

        .dashboard-card {
            border-radius: 18px;
            transition: 0.3s;
        }

        .dashboard-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.18);
        }
    </style>
</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow px-4">
    <span class="navbar-brand fw-bold">
        🏦 Loan Eligibility & EMI System
    </span>

    <div class="ms-auto d-flex align-items-center">
        <span class="text-white me-3">
            Welcome, <b><%= user.getName() %></b>
        </span>

        <a href="logout" class="btn btn-danger">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </div>
</nav>

<!-- ================= CONTENT ================= -->

<div class="container mt-4">

    <!-- Welcome Banner -->
    <div class="dashboard-header mb-4">
        <h4>Hello, <%= user.getName() %> 👋</h4>
        <p class="mb-0">
            Manage your loans, EMI details and profile from one place.
        </p>
    </div>

    <!-- Cards -->
    <div class="row g-4">

        <!-- Apply Loan -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-cash-stack text-primary fs-1"></i>
                <h5 class="mt-3">Apply Loan</h5>
                <p class="text-muted">
                    Check eligibility and calculate EMI instantly.
                </p>
                <a href="applyLoan.jsp" class="btn btn-primary w-100">
                    Apply Loan
                </a>
            </div>
        </div>

        <!-- Loan Status -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-clipboard-check-fill text-success fs-1"></i>
                <h5 class="mt-3">Loan Status</h5>
                <p class="text-muted">
                    Track approval and EMI details.
                </p>
                <a href="loanStatus" class="btn btn-success w-100">
                    View Status
                </a>
            </div>
        </div>

        <!-- Profile -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-person-circle text-secondary fs-1"></i>
                <h5 class="mt-3">My Profile</h5>
                <p class="text-muted">
                    View and update personal details.
                </p>
                <a href="profile.jsp" class="btn btn-secondary w-100">
                    My Profile
                </a>
            </div>
        </div>

    </div>

</div>

</body>
</html>
