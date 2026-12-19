
package com.glowcart.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if ("admin@glowcart.com".equals(
                email == null ? null : email.trim())
                && "admin123".equals(password)) {

            HttpSession session = request.getSession();
            session.setAttribute("admin", "true");

            response.sendRedirect(
                    request.getContextPath() + "/admin-dashboard");

        } else {

            response.sendRedirect(
                    request.getContextPath() + "/admin-login.jsp?error=1");
        }
    }
}
