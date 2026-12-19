<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>GlowCart | Customer Registration</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #fff0f5;
            font-family: Arial, sans-serif;
        }

        .register-container {
            max-width: 500px;
            margin: 40px auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .brand {
            color: #d63384;
            font-weight: bold;
            text-align: center;
            font-size: 30px;
        }

        .btn-register {
            background: #d63384;
            color: white;
            width: 100%;
        }

        .btn-register:hover {
            background: #b52b70;
            color: white;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="register-container">

        <h2 class="brand">GlowCart</h2>

        <h4 class="text-center mb-4">
            Create Your Account
        </h4>

        <% if (request.getAttribute("message") != null) { %>

            <div class="alert alert-info">
                <%= request.getAttribute("message") %>
            </div>

        <% } %>

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text"
                       name="name"
                       class="form-control"
                       placeholder="Enter your name"
                       required>
            </div>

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
                       placeholder="Enter password"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Phone Number</label>
                <input type="tel"
                       name="phone"
                       class="form-control"
                       placeholder="Enter phone number"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Address</label>
                <textarea name="address"
                          class="form-control"
                          rows="3"
                          placeholder="Enter your address"
                          required></textarea>
            </div>

            <button type="submit"
                    class="btn btn-register py-2">
                Register Now
            </button>

        </form>
            </form>

            <p class="text-center mt-3">
                Already have an account?
                <a href="login.jsp">Login Here</a>
            </p>

        </div>

        <p class="text-center mt-3">
            Already have an account?
            <a href="login.jsp">Login Here</a>
        </p>

        <p class="text-center">
            <a href="index.jsp">Back to Home</a>
        </p>

    </div>

</div>

</body>
</html>