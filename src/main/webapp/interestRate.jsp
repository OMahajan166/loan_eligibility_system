<%@ page import="java.sql.*, com.demo.*" %>

<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    double rate = 0;

    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps =
            con.prepareStatement("SELECT interest_rate FROM interest_rates WHERE rate_id = 1");
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            rate = rs.getDouble("interest_rate");
        }
    } catch(Exception e){
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Interest Rate Management</title>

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

        .rate-card {
            border-radius: 20px;
        }

        .rate-header {
            background: linear-gradient(to right, #141e30, #243b55);
            color: white;
            padding: 25px;
            border-radius: 20px 20px 0 0;
            text-align: center;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-dark shadow px-4">
    <span class="navbar-brand fw-bold">
        Interest Rate Control
    </span>

    <a href="adminDashboard.jsp" class="btn btn-light btn-sm">
        Back
    </a>
</nav>

<div class="container mt-5 col-md-5">

    <div class="card rate-card shadow-lg">

        <div class="rate-header">
            <h4>Interest Rate Management</h4>
            <p class="mb-0">
                Update loan interest rate used for EMI calculation
            </p>
        </div>

        <div class="card-body p-4">

            <form action="updateInterest" method="post">

                <div class="mb-3">
                    <label class="form-label fw-semibold">
                        Current Interest Rate (%)
                    </label>
                    <input type="text"
                           class="form-control"
                           value="<%= rate %>"
                           disabled>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">
                        Update Interest Rate (%)
                    </label>
                    <input type="number"
                           step="0.01"
                           name="rate"
                           class="form-control"
                           placeholder="Enter new interest rate"
                           required>
                </div>

                <button class="btn btn-primary w-100 py-2">
                    Update Interest Rate
                </button>

            </form>

        </div>

    </div>

</div>

</body>
</html>
