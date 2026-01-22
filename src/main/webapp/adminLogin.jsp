<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .admin-card {
            width: 380px;
            border-radius: 22px;
        }

        .admin-header {
            background: linear-gradient(to right, #000000, #434343);
            color: white;
            border-radius: 22px 22px 0 0;
            padding: 22px;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="card admin-card shadow-lg">

    <div class="admin-header">
        <h4>Admin Login</h4>
        <p class="mb-0">Authorized personnel only</p>
    </div>

    <div class="card-body p-4">

        <form action="adminLogin" method="post">

            <div class="mb-3">
                <label class="form-label">Username</label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="bi bi-person-fill"></i>
                    </span>
                    <input type="text"
                           name="username"
                           class="form-control"
                           placeholder="Enter admin username"
                           required>
                </div>
            </div>

            <div class="mb-4">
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

            <button class="btn btn-dark w-100 py-2">
                Login
            </button>

        </form>

        <div class="text-center mt-3">
            <a href="index.jsp" class="text-decoration-none">
                ← Back to Home
            </a>
        </div>

    </div>

</div>

</body>
</html>
