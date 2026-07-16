package com.firstsmile.servlet;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private Map<Integer, Integer> getCart(HttpSession session) {
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new LinkedHashMap<Integer, Integer>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Map<Integer, Integer> cart = getCart(session);

        String action = req.getParameter("action");
        String pidStr = req.getParameter("productId");

        if (action != null && pidStr != null) {
            try {
                int productId = Integer.parseInt(pidStr);

                if ("add".equals(action)) {
                    int qty = cart.containsKey(productId) ? cart.get(productId) : 0;
                    cart.put(productId, qty + 1);

                } else if ("increment".equals(action)) {
                    int qty = cart.containsKey(productId) ? cart.get(productId) : 0;
                    cart.put(productId, qty + 1);

                } else if ("decrement".equals(action)) {
                    int qty = cart.containsKey(productId) ? cart.get(productId) : 0;
                    if (qty <= 1) {
                        cart.remove(productId);
                    } else {
                        cart.put(productId, qty - 1);
                    }

                } else if ("remove".equals(action)) {
                    cart.remove(productId);
                }
            } catch (NumberFormatException e) {
               
            }
        } else if ("clear".equals(action)) {
            cart.clear();
        }

        resp.sendRedirect(req.getContextPath() + "/cart.jsp");
    }
}
