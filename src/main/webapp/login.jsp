<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>User Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #1e3c72, #2a5298);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-card {
            width: 420px;
            border-radius: 20px;
        }

        .login-header {
            background: linear-gradient(to right, #198754, #28a745);
            color: white;
            border-radius: 20px 20px 0 0;
            padding: 20px;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="card login-card shadow-lg">

    <div class="login-header">
        <h4>User Login</h4>
        <p class="mb-0">Access your loan dashboard</p>
    </div>

    <div class="card-body p-4">

        <% if(request.getParameter("error") != null){ %>
            <div class="alert alert-danger text-center">
                Invalid email or password
            </div>
        <% } %>

        <form action="login" method="post">

            <div class="mb-3">
                <label class="form-label">Email</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="bi bi-envelope-fill"></i>
                    </span>
                    <input type="email"
                           name="email"
                           class="form-control"
                           placeholder="Enter your email"
                           required>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="bi bi-lock-fill"></i>
                    </span>
                    <input type="password"
                           name="password"
                           class="form-control"
                           placeholder="Enter password"
                           required>
                </div>
            </div>

            <button class="btn btn-success w-100 py-2">
                <i class="bi bi-box-arrow-in-right"></i>
                Login
            </button>

        </form>

        <div class="text-center mt-3">
            New user?
            <a href="register.jsp" class="text-decoration-none fw-semibold">
                Register here
            </a>
        </div>

        <div class="text-center mt-2">
            <a href="index.jsp" class="text-decoration-none">
                ← Back to Home
            </a>
        </div>

    </div>

</div>

</body>
</html>
