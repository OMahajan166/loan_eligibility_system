<%@ page import="java.sql.*, com.demo.*" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    int total = 0, approved = 0, rejected = 0, pending = 0;

    try {
        Connection con = DBConnection.getConnection();

        ResultSet rs = con.createStatement()
            .executeQuery(
              "SELECT application_status, COUNT(*) cnt " +
              "FROM loan_applications GROUP BY application_status"
            );

        while(rs.next()){
            String s = rs.getString(1);
            int c = rs.getInt(2);

            total += c;

            if("APPROVED".equals(s)) approved = c;
            else if("REJECTED".equals(s)) rejected = c;
            else pending = c;
        }

    } catch(Exception e){
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Loan Reports</title>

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

        .report-card {
            border-radius: 20px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.12);
        }

        .report-header {
            background: linear-gradient(to right, #1d4350, #a43931);
            color: white;
            padding: 25px;
            border-radius: 20px 20px 0 0;
        }

        .stat-box {
            border-radius: 16px;
            padding: 25px;
            color: white;
            text-align: center;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-dark shadow px-4">
    <span class="navbar-brand fw-bold">
        Loan Reports
    </span>

    <a href="adminDashboard.jsp" class="btn btn-light btn-sm">
        Back
    </a>
</nav>

<div class="container mt-4">

    <!-- Header -->
    <div class="report-header mb-4">
        <h4>Loan Application Summary</h4>
        <p class="mb-0">
            Real-time system statistics from database
        </p>
    </div>

    <!-- Stats -->
    <div class="row g-4">

        <div class="col-md-3">
            <div class="stat-box bg-primary">
                <h5>Total Applications</h5>
                <h2><%= total %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-box bg-success">
                <h5>Approved</h5>
                <h2><%= approved %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-box bg-danger">
                <h5>Rejected</h5>
                <h2><%= rejected %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-box bg-warning text-dark">
                <h5>Pending</h5>
                <h2><%= pending %></h2>
            </div>
        </div>

    </div>

</div>

</body>
</html>
