
package com.glowcart.controller;

import com.glowcart.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.List;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String customerName =
                request.getParameter("customerName");

        String address =
                request.getParameter("address");

        String paymentMethod =
                request.getParameter("paymentMethod");

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                    request.getContextPath() + "/Login.jsp");
            return;
        }

        List<String> cart =
                (List<String>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(
                    request.getContextPath() + "/cart.jsp");
            return;
        }

        if (customerName == null || customerName.trim().isEmpty()
                || address == null || address.trim().isEmpty()) {
            response.sendRedirect(
                    request.getContextPath() + "/checkout.jsp");
            return;
        }

        BigDecimal total = BigDecimal.ZERO;
        StringBuilder products = new StringBuilder();

        try {
            for (String item : cart) {

                String[] parts = item.split(" - Rs\\. ");

                BigDecimal price = new BigDecimal(parts[1]);

                total = total.add(price);

                products.append(item).append("\n");
            }

            String sql = "INSERT INTO orders "
                    + "(customer_name, address, payment_method, "
                    + "total_amount, products) "
                    + "VALUES (?, ?, ?, ?, ?)";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(
                         sql, Statement.RETURN_GENERATED_KEYS)) {

                if (con == null) {
                    throw new ServletException(
                            "Database connection failed.");
                }

                ps.setString(1, customerName.trim());
                ps.setString(2, address.trim());
                ps.setString(3, paymentMethod);
                ps.setBigDecimal(4, total);
                ps.setString(5, products.toString());

                ps.executeUpdate();

                try (ResultSet rs = ps.getGeneratedKeys()) {

                    if (rs.next()) {

                        int orderId = rs.getInt(1);

                        session.removeAttribute("cart");

                        response.sendRedirect(
                                request.getContextPath()
                                        + "/order-success.jsp?orderId="
                                        + orderId);
                    }
                }
            }

        } catch (Exception e) {
            throw new ServletException(
                    "Unable to place order.", e);
        }
    }
}
