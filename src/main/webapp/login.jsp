
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>GlowCart | Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #fff0f5;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-box {
            background: white;
            width: 100%;
            max-width: 420px;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .brand {
            color: #e75480;
            font-weight: bold;
        }

        .admin-link {
            color: #e75480;
            font-weight: bold;
            text-decoration: none;
        }

        .admin-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="login-box">

    <h2 class="text-center brand">GlowCart</h2>
    <h4 class="text-center mb-4">Customer Login</h4>

    <% if (request.getAttribute("message") != null) { %>
        <div class="alert alert-danger">
            <%= request.getAttribute("message") %>
        </div>
    <% } %>

    <form action="${pageContext.request.contextPath}/login"
          method="post">

        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email"
                   name="email"
                   class="form-control"
                   placeholder="Enter your email"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password"
                   name="password"
                   class="form-control"
                   placeholder="Enter your password"
                   required>
        </div>

        <button type="submit"
                class="btn btn-danger w-100">
            Login
        </button>

    </form>

    <p class="text-center mt-3">
        Don't have an account?
        <a href="register.jsp">Register Here</a>
    </p>

    <hr>

    <p class="text-center mb-0">
        Are you an Admin?
        <a href="${pageContext.request.contextPath}/admin-login.jsp"
           class="admin-link">
            Admin Login
        </a>
    </p>

</div>

</body>
</html>
