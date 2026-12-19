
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

@WebServlet("/update-order-status")
public class UpdateOrderStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"true".equals(session.getAttribute("admin"))) {

            response.sendRedirect(
                    request.getContextPath() + "/admin-login.jsp");
            return;
        }

        String orderId = request.getParameter("orderId");
        String status = request.getParameter("status");

        if (orderId == null ||
                !orderId.matches("\\d+") ||
                status == null ||
                !(status.equals("Pending") ||
                        status.equals("Shipped") ||
                        status.equals("Delivered"))) {

            response.sendRedirect(
                    request.getContextPath() + "/admin-dashboard");
            return;
        }

        String sql = "UPDATE orders SET status = ? WHERE order_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, Integer.parseInt(orderId));

            ps.executeUpdate();

            response.sendRedirect(
                    request.getContextPath() + "/admin-dashboard");

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to update order status.", e);
        }
    }
}
