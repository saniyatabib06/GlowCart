package com.glowcart.controller;

import com.glowcart.dao.CustomerDAO;
import com.glowcart.model.Customer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        Customer customer = new Customer(
                name, email, password, phone, address
        );

        CustomerDAO dao = new CustomerDAO();

        boolean result = dao.registerCustomer(customer);

        if (result) {

            request.setAttribute(
                    "message",
                    "Registration Successful!"
            );

        } else {

            request.setAttribute(
                    "message",
                    "Registration Failed! Please try again."
            );
        }

        request.getRequestDispatcher("/register.jsp")
                .forward(request, response);
    }
}