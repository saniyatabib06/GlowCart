
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Login | GlowCart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f8f5f7;
            font-family: Arial, sans-serif;
        }

        .login-box {
            max-width: 420px;
            margin: 100px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
        }

        h2 {
            color: #e75480;
            text-align: center;
            margin-bottom: 25px;
        }

        .login-btn {
            background: #e75480;
            color: white;
            width: 100%;
            padding: 11px;
            border: none;
            border-radius: 6px;
        }

        .login-btn:hover {
            background: #d63f70;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="login-box">

        <h2>Admin Login</h2>

        <% if ("1".equals(request.getParameter("error"))) { %>

            <div class="alert alert-danger">
                Invalid Email or Password!
            </div>

        <% } %>

        <form action="<%= request.getContextPath() %>/admin-login"
              method="post">

            <div class="mb-3">
                <label class="form-label">Admin Email</label>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter admin email"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter password"
                       required>
            </div>

            <button type="submit" class="login-btn">
                Login as Admin
            </button>

        </form>

    </div>

</div>

</body>
</html>
