
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Successful | GlowCart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f8f5f7;
            font-family: Arial, sans-serif;
        }

        .success-box {
            max-width: 550px;
            margin: 100px auto;
            padding: 40px;
            background: white;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
        }

        .success-icon {
            font-size: 60px;
            color: #28a745;
        }

        .shop-btn {
            background: #e75480;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 6px;
        }
    </style>
</head>

<body>

<div class="success-box">

    <div class="success-icon">&#10004;</div>

    <h2 class="mt-3">Order Placed Successfully!</h2>

    <p class="text-muted">
        Thank you for shopping with GlowCart.
    </p>

    <h5>
        Your Order ID:
        <%= request.getParameter("orderId") %>
    </h5>

    <br>

    <a href="index.jsp" class="shop-btn">
        Continue Shopping
    </a>

</div>

</body>
</html>
