package com.firstsmile.servlet;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.firstsmile.dao.CartDAO;
import com.firstsmile.dao.OrdersDAO;
import com.firstsmile.dao.PaymentDAO;
import com.firstsmile.dao.ProductDAO;
import com.firstsmile.daoimpl.CartDAOImpl;
import com.firstsmile.daoimpl.OrdersDAOImpl;
import com.firstsmile.daoimpl.PaymentDAOImpl;
import com.firstsmile.daoimpl.ProductDAOImpl;
import com.firstsmile.dto.CartItem;
import com.firstsmile.dto.Orders;
import com.firstsmile.dto.Payment;
import com.firstsmile.dto.Product;
import com.firstsmile.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

        ProductDAO pdao = new ProductDAOImpl();
        List<Product> allProducts = pdao.getAllProducts();
        Map<Integer, Product> productLookup = new HashMap<Integer, Product>();
        for (Product p : allProducts) {
            productLookup.put(p.getProduct_id(), p);
        }

        double total = 0.0;
        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            Product p = productLookup.get(entry.getKey());
            if (p != null) {
                total += p.getProduct_price().doubleValue() * entry.getValue();
            }
        }

        if (total <= 0) {
            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

        String paymentMethod = req.getParameter("paymentMethod");
        if (paymentMethod == null || paymentMethod.trim().isEmpty()) {
            paymentMethod = "Cash on Delivery";
        }

        PaymentDAO paydao = new PaymentDAOImpl();
        Payment payment = new Payment();
        payment.setPayment_method(paymentMethod);
        payment.setAmount(total);
        payment.setPayment_status("success");
        int paymentId = paydao.addPayment(payment);

        OrdersDAO odao = new OrdersDAOImpl();
        Orders order = new Orders();
        order.setUid(user.getUid());
        order.setPayment_id(paymentId);
        int orderId = odao.addOrders(order);

        CartDAO cartDao = new CartDAOImpl();
        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            CartItem item = new CartItem();
            item.setOrder_id(orderId);
            item.setProduct_id(entry.getKey());
            item.setQuantity(entry.getValue());
            cartDao.addCartItem(item);
        }
        cart.clear();

        resp.sendRedirect(req.getContextPath() + "/order-success.jsp?orderId=" + orderId
                + "&total=" + total);
    }
}