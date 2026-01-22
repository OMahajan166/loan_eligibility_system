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

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }

        .dashboard-header {
            background: linear-gradient(to right, #141e30, #243b55);
            color: white;
            padding: 32px;
            border-radius: 20px;
        }

        .dashboard-card {
            border-radius: 18px;
            transition: all 0.35s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 18px 35px rgba(0,0,0,0.2);
        }

        .card i {
            transition: 0.3s;
        }

        .dashboard-card:hover i {
            transform: scale(1.1);
        }
    </style>
</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow px-4">
    <span class="navbar-brand fw-bold">
        Loan Eligibility & EMI System
    </span>

    <div class="ms-auto d-flex align-items-center">
        <span class="text-white me-3">
            Welcome, <b><%= user.getName() %></b>
        </span>

        <a href="logout" class="btn btn-danger btn-sm">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </div>
</nav>

<!-- ================= CONTENT ================= -->

<div class="container mt-4">

    <!-- Welcome Section -->
    <div class="dashboard-header mb-4">
        <h4>Hello, <%= user.getName() %></h4>
        <p class="mb-0">
            Manage your loans, EMI processing and personal profile easily.
        </p>
    </div>

    <!-- Dashboard Cards -->
    <div class="row g-4">

        <!-- Apply Loan -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-cash-stack text-primary fs-1"></i>
                <h5 class="mt-3">Apply Loan</h5>
                <p class="text-muted">
                    Submit new loan request and calculate EMI instantly.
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
                    Track approval status and EMI details.
                </p>
                <a href="loanStatus" class="btn btn-success w-100">
                    View Status
                </a>
            </div>
        </div>

        <!-- Profile -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-person-lines-fill text-secondary fs-1"></i>
                <h5 class="mt-3">My Profile</h5>
                <p class="text-muted">
                    View or update your personal information.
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
