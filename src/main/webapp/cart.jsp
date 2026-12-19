
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>GlowCart | My Cart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f8f5f7;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background-color: white;
            padding: 18px 0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .logo {
            color: #e75480;
            font-size: 28px;
            font-weight: bold;
            text-decoration: none;
        }

        .cart-container {
            max-width: 950px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
        }

        .product-row {
            padding: 20px 0;
            border-bottom: 1px solid #eee;
        }

        .remove-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 8px 18px;
            border-radius: 6px;
            cursor: pointer;
        }

        .remove-btn:hover {
            background-color: #bb2d3b;
        }

        .total {
            color: #e75480;
            font-size: 26px;
            font-weight: bold;
        }

        .empty-cart {
            text-align: center;
            padding: 50px 10px;
        }

        .shop-btn {
            background-color: #e75480;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 6px;
            text-decoration: none;
        }
    </style>

</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="container d-flex justify-content-between align-items-center">

        <a href="index.jsp" class="logo">
            GlowCart.
        </a>

        <a href="products.jsp" class="btn btn-outline-dark">
            Continue Shopping
        </a>

    </div>
</nav>


<!-- Cart Section -->
<div class="cart-container">

    <h2 class="mb-4">My Shopping Cart</h2>

    <%
        List<String> cart =
            (List<String>) session.getAttribute("cart");

        int total = 0;
    %>


    <% if (cart == null || cart.isEmpty()) { %>

        <div class="empty-cart">

            <h3>Your Cart is Empty!</h3>

            <p class="text-muted">
                You haven't added any products yet.
            </p>

            <a href="products.jsp" class="shop-btn">
                Shop Now
            </a>

        </div>

    <% } else { %>


        <% for (String item : cart) {

            String[] parts = item.split(" - Rs\\. ");

            String productName = parts[0];

            int price = Integer.parseInt(parts[1]);

            total = total + price;
        %>


        <!-- Product Row -->
        <div class="row align-items-center product-row">

            <div class="col-md-6">

                <h5><%= productName %></h5>

            </div>

            <div class="col-md-3">

                <strong>Rs. <%= price %></strong>

            </div>

            <div class="col-md-3">

                <form action="<%= request.getContextPath() %>/remove-from-cart"
                      method="post">

                    <input type="hidden"
                           name="productName"
                           value="<%= productName %>">

                    <button type="submit" class="remove-btn">
                        Remove
                    </button>

                </form>

            </div>

        </div>


        <% } %>


        <!-- Total Section -->
        <div class="text-end mt-4">

            <h4>Total Amount</h4>

            <div class="total">
                Rs. <%= total %>
            </div>

           <a href="checkout.jsp" class="btn btn-dark mt-3">
               Proceed to Checkout
           </a>

        </div>

    <% } %>

</div>


</body>
</html>
