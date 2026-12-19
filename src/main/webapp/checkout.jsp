
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    List<String> cart =
        (List<String>) session.getAttribute("cart");

    if (cart == null || cart.isEmpty()) {
        response.sendRedirect("cart.jsp");
        return;
    }

    int total = 0;

    for (String item : cart) {
        String[] parts = item.split(" - Rs\\. ");
        total += Integer.parseInt(parts[1]);
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>GlowCart | Checkout</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f8f5f7;
            font-family: Arial, sans-serif;
        }

        .checkout-box {
            max-width: 650px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
        }

        h2 {
            color: #e75480;
            margin-bottom: 25px;
        }

        .total {
            color: #e75480;
            font-size: 25px;
            font-weight: bold;
        }

        .order-btn {
            background: #e75480;
            color: white;
            border: none;
            padding: 12px;
            width: 100%;
            border-radius: 6px;
        }

        .order-btn:hover {
            background: #d63f70;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="checkout-box">

        <h2>Checkout</h2>

        <h5>Order Summary</h5>

        <% for (String item : cart) { %>

            <p><%= item %></p>

        <% } %>

        <hr>

        <h5>Total Amount</h5>

        <div class="total mb-4">
            Rs. <%= total %>
        </div>

        <form action="<%= request.getContextPath() %>/place-order"
              method="post">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text"
                       name="customerName"
                       class="form-control"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Delivery Address</label>
                <textarea name="address"
                          class="form-control"
                          rows="3"
                          required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Payment Method</label>

                <select name="paymentMethod" class="form-control">
                    <option value="Cash on Delivery">
                        Cash on Delivery
                    </option>
                </select>
            </div>

            <button type="submit" class="order-btn">
                Place Order
            </button>

        </form>

    </div>

</div>

</body>
</html>

