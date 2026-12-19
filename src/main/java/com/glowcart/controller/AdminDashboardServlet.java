
package com.glowcart.controller;

import com.glowcart.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"true".equals(session.getAttribute("admin"))) {

            response.sendRedirect(
                    request.getContextPath() + "/admin-login.jsp");
            return;
        }

        String countSql = "SELECT COUNT(*) FROM orders";

        String salesSql =
                "SELECT COALESCE(SUM(total_amount), 0) FROM orders";

        String ordersSql =
                "SELECT * FROM orders ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection()) {

            try (PreparedStatement ps = con.prepareStatement(countSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    request.setAttribute("totalOrders", rs.getInt(1));
                }
            }

            try (PreparedStatement ps = con.prepareStatement(salesSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    request.setAttribute("totalSales",
                            rs.getBigDecimal(1));
                }
            }

            try (PreparedStatement ps = con.prepareStatement(ordersSql);
                 ResultSet rs = ps.executeQuery()) {

                java.util.List<java.util.Map<String, Object>> orderList =
                        new java.util.ArrayList<>();

                while (rs.next()) {

                    java.util.Map<String, Object> order =
                            new java.util.HashMap<>();

                    order.put("order_id", rs.getInt("order_id"));
                    order.put("customer_name",
                            rs.getString("customer_name"));
                    order.put("address", rs.getString("address"));
                    order.put("payment_method",
                            rs.getString("payment_method"));
                    order.put("total_amount",
                            rs.getBigDecimal("total_amount"));
                    order.put("order_date",
                            rs.getTimestamp("order_date"));
                    order.put("status", rs.getString("status"));

                    orderList.add(order);
                }

                request.setAttribute("orders", orderList);
            }

            request.getRequestDispatcher("/admin-dashboard.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            throw new ServletException(
                    "Unable to load admin dashboard.", e);
        }
    }
}
