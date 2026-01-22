<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Loan Eligibility & EMI Process System</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }

        .hero-section {
            background: linear-gradient(to right, #003973, #e5e5be);
            color: white;
            padding: 100px 20px;
            text-align: center;
        }

        .hero-section h1 {
            font-size: 42px;
            font-weight: bold;
        }

        .feature-card {
            border-radius: 15px;
            transition: 0.3s;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
        }

        footer {
            background: #212529;
            color: white;
            padding: 15px 0;
        }
    </style>
</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp">
            🏦 Loan System
        </a>

        <button class="navbar-toggler" data-bs-toggle="collapse"
                data-bs-target="#navmenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navmenu">
            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link active" href="index.jsp">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="login.jsp">User Login</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="register.jsp">Register</a>
                </li>

                <!-- ✅ ADMIN LOGIN ADDED -->
                <li class="nav-item">
                    <a class="nav-link text-warning fw-bold" href="adminLogin.jsp">
                        Admin Login
                    </a>
                </li>

            </ul>
        </div>
    </div>
</nav>

<!-- ================= HERO SECTION ================= -->

<section class="hero-section">
    <div class="container">
        <h1>Loan Eligibility & EMI Process System</h1>
        <p class="lead mt-3">
            Check eligibility, calculate EMI and apply for loan instantly
        </p>

        <a href="login.jsp" class="btn btn-light btn-lg mt-3">
            User Login
        </a>

        <!-- ✅ ADMIN LOGIN BUTTON -->
        <a href="adminLogin.jsp" class="btn btn-warning btn-lg mt-3 ms-2">
            Admin Login
        </a>
    </div>
</section>

<!-- ================= FEATURES ================= -->

<section class="container my-5">

    <div class="row text-center mb-4">
        <h2 class="fw-bold">System Features</h2>
        <p class="text-muted">Fast • Secure • Reliable</p>
    </div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="card feature-card p-4 text-center shadow-sm">
                <i class="bi bi-check-circle-fill text-success fs-1"></i>
                <h5 class="mt-3">Loan Eligibility Check</h5>
                <p class="text-muted">
                    Automatically checks eligibility based on income and age.
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card feature-card p-4 text-center shadow-sm">
                <i class="bi bi-calculator-fill text-primary fs-1"></i>
                <h5 class="mt-3">EMI Calculator</h5>
                <p class="text-muted">
                    Calculates EMI instantly using banking formula.
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card feature-card p-4 text-center shadow-sm">
                <i class="bi bi-shield-lock-fill text-danger fs-1"></i>
                <h5 class="mt-3">Secure System</h5>
                <p class="text-muted">
                    Login authentication with session management.
                </p>
            </div>
        </div>

    </div>

</section>

<!-- ================= FOOTER ================= -->

<footer>
    <div class="container text-center">
        <p class="mb-1">
            © 2026 Loan Eligibility & EMI Process System
        </p>
        <small>
            Developed using JSP • Servlets • JDBC • MySQL
        </small>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
