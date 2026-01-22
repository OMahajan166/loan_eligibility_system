<%@ page import="com.demo.Admin" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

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

        .dashboard-card {
            border-radius: 18px;
            transition: 0.3s;
        }

        .dashboard-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.18);
        }

        .welcome-box {
            background: linear-gradient(to right, #141e30, #243b55);
            color: white;
            border-radius: 20px;
            padding: 30px;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-dark shadow px-4">
    <span class="navbar-brand fw-bold">
        Admin Panel
    </span>

    <a href="logout" class="btn btn-danger btn-sm">
        Logout
    </a>
</nav>

<div class="container mt-4">

    <!-- Welcome -->
    <div class="welcome-box mb-4">
        <h4>Welcome Admin</h4>
        <p class="mb-0">
            Manage loan approvals and system operations
        </p>
    </div>

    <!-- Dashboard Cards -->
    <div class="row g-4">

        <!-- Loan Applications -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-file-earmark-text-fill text-primary fs-1"></i>
                <h5 class="mt-3">Loan Applications</h5>
                <p class="text-muted">
                    View all loan applications with EMI details.
                </p>
                <a href="viewLoans" class="btn btn-primary w-100">
                    View Applications
                </a>
            </div>
        </div>

        <!-- Reports -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-bar-chart-fill text-success fs-1"></i>
                <h5 class="mt-3">Reports</h5>
                <p class="text-muted">
                    EMI and eligibility reports.
                </p>
                <a href="reports.jsp" class="btn btn-success w-100">
    				View Reports
				</a>

            </div>
        </div>

        <!-- Interest Rate -->
        <div class="col-md-4">
            <div class="card dashboard-card shadow-sm p-4 text-center">
                <i class="bi bi-gear-fill text-warning fs-1"></i>
                <h5 class="mt-3">Interest Rate</h5>
                <p class="text-muted">
                    Manage interest rates (future enhancement).
                </p>
                <a href="interestRate.jsp" class="btn btn-warning w-100">
    				Manage Rate
				</a>
                
            </div>
        </div>

    </div>

</div>

</body>
</html>
