
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    if (session.getAttribute("admin") == null ||
            !"true".equals(session.getAttribute("admin"))) {

        response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp");
        return;
    }

    Integer totalOrders =
            (Integer) request.getAttribute("totalOrders");

    java.math.BigDecimal totalSales =
            (java.math.BigDecimal) request.getAttribute("totalSales");

    List<Map<String, Object>> orders =
            (List<Map<String, Object>>) request.getAttribute("orders");

    if (totalOrders == null) totalOrders = 0;
    if (totalSales == null) totalSales = java.math.BigDecimal.ZERO;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | GlowCart</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f8f5f7;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background: #e75480;
        }

        .navbar-brand {
            color: white;
            font-size: 25px;
            font-weight: bold;
        }

        .dashboard-title {
            color: #333;
            font-weight: bold;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
        }

        .stat-card h5 {
            color: #777;
        }

        .stat-card h2 {
            color: #e75480;
            font-weight: bold;
        }

        .table-container {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-top: 30px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
        }

        .table thead {
            background: #e75480;
            color: white;
        }

        .update-btn {
            background: #e75480;
            color: white;
            border: none;
        }

        .update-btn:hover {
            background: #d63f70;
            color: white;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-dark">
    <div class="container">
        <span class="navbar-brand">GlowCart Admin</span>

        <a href="<%= request.getContextPath() %>/admin-logout"
           class="btn btn-light">
            Logout
        </a>
    </div>
</nav>

<div class="container mt-5">

    <h2 class="dashboard-title mb-4">
        Admin Dashboard
    </h2>

    <div class="row g-4">

        <div class="col-md-6">
            <div class="stat-card">
                <h5>Total Orders</h5>
                <h2><%= totalOrders %></h2>
            </div>
        </div>

        <div class="col-md-6">
            <div class="stat-card">
                <h5>Total Sales</h5>
                <h2>Rs. <%= totalSales %></h2>
            </div>
        </div>

    </div>

    <div class="table-container">

        <h4 class="mb-4">All Customer Orders</h4>

        <div class="table-responsive">

            <table class="table table-bordered table-hover">

                <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Customer Name</th>
                    <th>Address</th>
                    <th>Payment</th>
                    <th>Amount</th>
                    <th>Order Date</th>
                    <th>Status</th>
                </tr>
                </thead>

                <tbody>

                <% if (orders != null && !orders.isEmpty()) { %>

                    <% for (Map<String, Object> order : orders) {
                        String currentStatus = String.valueOf(order.get("status"));
                    %>

                    <tr>
                        <td><%= order.get("order_id") %></td>

                        <td><%= order.get("customer_name") %></td>

                        <td><%= order.get("address") %></td>

                        <td><%= order.get("payment_method") %></td>

                        <td>Rs. <%= order.get("total_amount") %></td>

                        <td><%= order.get("order_date") %></td>

                        <td>
                            <form action="<%= request.getContextPath() %>/update-order-status"
                                  method="post">

                                <input type="hidden"
                                       name="orderId"
                                       value="<%= order.get("order_id") %>">

                                <div class="d-flex gap-2">

                                    <select name="status"
                                            class="form-select form-select-sm">

                                        <option value="Pending"
                                            <%= "Pending".equalsIgnoreCase(currentStatus) ? "selected" : "" %>>
                                            Pending
                                        </option>

                                        <option value="Shipped"
                                            <%= "Shipped".equalsIgnoreCase(currentStatus) ? "selected" : "" %>>
                                            Shipped
                                        </option>

                                        <option value="Delivered"
                                            <%= "Delivered".equalsIgnoreCase(currentStatus) ? "selected" : "" %>>
                                            Delivered
                                        </option>

                                    </select>

                                    <button type="submit"
                                            class="btn update-btn btn-sm">
                                        Update
                                    </button>

                                </div>
                            </form>
                        </td>
                    </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="7" class="text-center">
                            No Orders Found
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>
    </div>

</div>

</body>
</html>
