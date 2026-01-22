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
    <title>Edit Profile</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<nav class="navbar navbar-dark bg-dark px-4">
    <span class="navbar-brand">Edit Profile</span>
    <a href="profile.jsp" class="btn btn-light">Back</a>
</nav>

<div class="container mt-5 col-md-6">

    <div class="card shadow p-4">

        <form action="updateProfile" method="post">

            <div class="mb-3">
                <label>Name</label>
                <input type="text" name="name"
                       value="<%= user.getName() %>"
                       class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Email (cannot change)</label>
                <input type="email"
                       value="<%= user.getEmail() %>"
                       class="form-control" readonly>
            </div>

            <div class="mb-3">
                <label>Age</label>
                <input type="number" name="age"
                       value="<%= user.getAge() %>"
                       class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Monthly Income</label>
                <input type="number" name="income"
                       value="<%= user.getIncome() %>"
                       class="form-control" required>
            </div>

            <div class="mb-3">
                <label>Job Type</label>
                <select name="jobType" class="form-select">
                    <option <%= user.getJobType().equals("Salaried")?"selected":"" %>>
                        Salaried
                    </option>
                    <option <%= user.getJobType().equals("Self-Employed")?"selected":"" %>>
                        Self-Employed
                    </option>
                </select>
            </div>

            <button class="btn btn-success w-100">
                Update Profile
            </button>

        </form>

    </div>

</div>

</body>
</html>
