<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #1e3c72, #2a5298);
            min-height: 100vh;
        }

        .register-card {
            border-radius: 22px;
        }

        .register-header {
            background: linear-gradient(to right, #0d6efd, #0b5ed7);
            color: white;
            border-radius: 22px 22px 0 0;
            padding: 22px;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card register-card shadow-lg">

                <div class="register-header">
                    <h4>Create Account</h4>
                    <p class="mb-0">Register to apply for loan & calculate EMI</p>
                </div>

                <div class="card-body p-4">

                    <% if(request.getParameter("error") != null){ %>
                        <div class="alert alert-danger text-center">
                            Registration failed. Please try again.
                        </div>
                    <% } %>

                    <form action="register" method="post">

                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text"
                                   name="name"
                                   class="form-control"
                                   placeholder="Enter full name"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email"
                                   name="email"
                                   class="form-control"
                                   placeholder="Enter email address"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Password</label>
                            <input type="password"
                                   name="password"
                                   class="form-control"
                                   placeholder="Create password"
                                   required>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Age</label>
                                <input type="number"
                                       name="age"
                                       class="form-control"
                                       required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Monthly Income</label>
                                <input type="number"
                                       name="income"
                                       class="form-control"
                                       required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Job Type</label>
                            <select name="jobType" class="form-select" required>
                                <option value="">Select job type</option>
                                <option value="Salaried">Salaried</option>
                                <option value="Self-Employed">Self-Employed</option>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 py-2">
                            Register
                        </button>

                    </form>

                    <div class="text-center mt-3">
                        Already registered?
                        <a href="login.jsp" class="fw-semibold text-decoration-none">
                            Login here
                        </a>
                    </div>

                    <div class="text-center mt-2">
                        <a href="index.jsp" class="text-decoration-none">
                            Back to Home
                        </a>
                    </div>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
