
package com.glowcart.controller;

import com.glowcart.dao.CustomerDAO;
import com.glowcart.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        CustomerDAO dao = new CustomerDAO();

        Customer customer = dao.loginCustomer(email, password);

        if (customer != null) {

            HttpSession session = request.getSession();
            session.setAttribute("customer", customer);

            response.sendRedirect(
                    request.getContextPath() + "/index.jsp");

        } else {

            request.setAttribute(
                    "message",
                    "Invalid Email or Password!");

            request.getRequestDispatcher("/login.jsp")
                    .forward(request, response);
        }
    }
}
