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
    <title>My Profile</title>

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

        .profile-card {
            border-radius: 20px;
        }

        .profile-header {
            background: linear-gradient(to right, #141e30, #243b55);
            color: white;
            padding: 25px;
            border-radius: 20px 20px 0 0;
            text-align: center;
        }

        table th {
            width: 40%;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-dark shadow px-4">
    <span class="navbar-brand fw-bold">User Profile</span>
    <a href="dashboard.jsp" class="btn btn-light btn-sm">Back</a>
</nav>

<div class="container mt-5 col-md-6">

    <div class="card profile-card shadow">

        <div class="profile-header">
            <h4>My Profile</h4>
            <p class="mb-0">Personal information used for loan eligibility</p>
        </div>

        <div class="card-body p-4">

            <table class="table table-bordered align-middle">

                <tr>
                    <th>Full Name</th>
                    <td><%= user.getName() %></td>
                </tr>

                <tr>
                    <th>Email</th>
                    <td><%= user.getEmail() %></td>
                </tr>

                <tr>
                    <th>Age</th>
                    <td><%= user.getAge() %></td>
                </tr>

                <tr>
                    <th>Monthly Income</th>
                    <td>₹ <%= user.getIncome() %></td>
                </tr>

                <tr>
                    <th>Job Type</th>
                    <td><%= user.getJobType() %></td>
                </tr>

            </table>

            <div class="text-center mt-4">
                <a href="editProfile.jsp" class="btn btn-primary px-4">
                    Edit Profile
                </a>
            </div>

        </div>

    </div>

</div>

</body>
</html>
