
<%@ page import="java.sql.ResultSet" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    ResultSet orders = (ResultSet) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders | GlowCart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f8f5f7;
            font-family: Arial, sans-serif;
        }

        .heading {
            color: #e75480;
            font-weight: bold;
        }

        .order-box {
            background: white;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.06);
        }

        .status {
            color: green;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container py-5">

    <h2 class="heading mb-4">My Orders</h2>

    <%
        boolean found = false;

        while (orders != null && orders.next()) {
            found = true;
    %>

    <div class="order-box">

        <h5>Order ID: <%= orders.getInt("order_id") %></h5>

        <p>
            <strong>Customer Name:</strong>
            <%= orders.getString("customer_name") %>
        </p>

        <p>
            <strong>Delivery Address:</strong>
            <%= orders.getString("address") %>
        </p>

        <p>
            <strong>Products:</strong><br>
            <%= orders.getString("products").replace("\n", "<br>") %>
        </p>

        <p>
            <strong>Payment:</strong>
            <%= orders.getString("payment_method") %>
        </p>

        <p>
            <strong>Total:</strong>
            Rs. <%= orders.getBigDecimal("total_amount") %>
        </p>

        <p>
            <strong>Order Date:</strong>
            <%= orders.getTimestamp("order_date") %>
        </p>

        <p class="status">
            Status: <%= orders.getString("status") %>
        </p>

    </div>

    <%
        }

        if (!found) {
    %>

        <div class="alert alert-info">
            You have not placed any orders yet.
        </div>

    <%
        }
    %>

    <a href="index.jsp" class="btn btn-dark mt-3">
        Continue Shopping
    </a>

</div>

</body>
</html>


