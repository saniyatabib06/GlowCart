
package com.glowcart.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/remove-from-cart")
public class RemoveCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String productName = request.getParameter("productName");

        HttpSession session = request.getSession(false);

        if (session != null && productName != null) {

            List<String> cart =
                    (List<String>) session.getAttribute("cart");

            if (cart != null) {

                cart.removeIf(item ->
                        item.startsWith(productName + " - Rs. ")
                );

                session.setAttribute("cart", cart);
            }
        }

        response.sendRedirect(
                request.getContextPath() + "/cart.jsp"
        );
    }
}
