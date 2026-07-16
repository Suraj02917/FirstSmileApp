<%@page import="com.firstsmile.dto.User"%>
<%@page import="com.firstsmile.dto.Orders"%>
<%@page import="com.firstsmile.dao.OrdersDAO"%>
<%@page import="com.firstsmile.daoimpl.OrdersDAOImpl"%>
<%@page import="com.firstsmile.dto.CartItem"%>
<%@page import="com.firstsmile.dao.CartDAO"%>
<%@page import="com.firstsmile.daoimpl.CartDAOImpl"%>
<%@page import="com.firstsmile.dto.Product"%>
<%@page import="com.firstsmile.dao.ProductDAO"%>
<%@page import="com.firstsmile.daoimpl.ProductDAOImpl"%>
<%@page import="com.firstsmile.dto.Payment"%>
<%@page import="com.firstsmile.dao.PaymentDAO"%>
<%@page import="com.firstsmile.daoimpl.PaymentDAOImpl"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Comparator"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="true"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    OrdersDAO odao = new OrdersDAOImpl();
    CartDAO cartdao = new CartDAOImpl();
    ProductDAO pdao = new ProductDAOImpl();
    PaymentDAO paydao = new PaymentDAOImpl();

    // Only this user's orders, newest first.
    List<Orders> myOrders = new ArrayList<Orders>();
    for (Orders o : odao.getAllOrders()) {
        if (o.getUid() == user.getUid()) {
            myOrders.add(o);
        }
    }
    myOrders.sort(new Comparator<Orders>() {
        public int compare(Orders a, Orders b) {
            return Integer.compare(b.getOrder_id(), a.getOrder_id());
        }
    });

    Map<Integer, Product> productLookup = new HashMap<Integer, Product>();
    for (Product p : pdao.getAllProducts()) {
        productLookup.put(p.getProduct_id(), p);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FirstSmile | My Orders</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
*, *::before, *::after { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins',sans-serif; }
:root {
  --pink:#ff82b6; --pink-dark:#ff4d9e; --cyan:#12c7ff; --green:#27c98a;
  --red:#ff6b81; --bg:#f4f7fc; --card-r:20px; --shadow:0 8px 28px rgba(0,0,0,.07);
  --txt-dark:#1e2a38; --txt-mid:#5a6a7e; --txt-light:#9aaabb; --border:#eaeff6;
}
body { background:var(--bg); color:var(--txt-dark); min-height:100vh; }
a { text-decoration:none; color:inherit; }

.topbar { background:white; border-bottom:1.5px solid var(--border); padding:18px 32px; display:flex; align-items:center; gap:14px; }
.back-link { font-size:13.5px; font-weight:600; color:var(--txt-mid); }
.back-link:hover { color:var(--pink-dark); }
.topbar-title { font-size:19px; font-weight:700; flex:1; }
.topbar-title span { color:var(--pink-dark); }

.page-wrap { max-width:820px; margin:32px auto; padding:0 24px 60px; }

.order-card {
  background:white; border-radius:var(--card-r); box-shadow:var(--shadow);
  padding:22px 24px; margin-bottom:20px;
}

.order-head {
  display:flex; justify-content:space-between; align-items:center;
  padding-bottom:14px; margin-bottom:14px; border-bottom:1.5px solid var(--border);
  flex-wrap:wrap; gap:8px;
}
.order-id { font-size:15px; font-weight:700; }
.order-id span { color:var(--pink-dark); }
.order-date { font-size:12.5px; color:var(--txt-light); }

.status-pill { font-size:11px; font-weight:700; padding:4px 12px; border-radius:20px; }
.status-pill.success { background:#f0fff8; color:var(--green); }
.status-pill.failed  { background:#fff0f3; color:var(--red); }
.status-pill.pending { background:#fff8ec; color:#c98a1f; }

.item-row { display:flex; justify-content:space-between; font-size:13.5px; padding:6px 0; color:var(--txt-mid); }
.item-row span:first-child { color:var(--txt-dark); }

.order-total {
  display:flex; justify-content:space-between; align-items:center;
  margin-top:14px; padding-top:14px; border-top:1.5px solid var(--border);
  font-size:15px; font-weight:700;
}

.empty { text-align:center; padding:70px 20px; color:var(--txt-light); }
.empty .big { font-size:56px; margin-bottom:14px; }
.empty a {
  display:inline-block; margin-top:16px; padding:12px 28px; border-radius:40px;
  background:linear-gradient(90deg,var(--pink),var(--pink-dark)); color:white;
  font-weight:600; font-size:13.5px;
}
</style>
</head>
<body>

<header class="topbar">
  <a class="back-link" href="dashboard.jsp">← Back to Shop</a>
  <div class="topbar-title">My <span>Orders</span></div>
</header>

<div class="page-wrap">

<% if (myOrders.isEmpty()) { %>
  <div class="empty">
    <div class="big">📦</div>
    <p>No orders yet.</p>
    <a href="dashboard.jsp">Start Shopping</a>
  </div>
<% } else {
    for (Orders o : myOrders) {
        List<CartItem> items = cartdao.getItemsByOrderId(o.getOrder_id());
        Payment pay = paydao.getPaymentById(o.getPayment_id());
        double orderTotal = 0.0;
        String status = (pay != null && pay.getPayment_status() != null) ? pay.getPayment_status() : "pending";
        String statusClass = status.equalsIgnoreCase("success") ? "success"
                            : status.equalsIgnoreCase("failed") ? "failed" : "pending";
%>
  <div class="order-card">
    <div class="order-head">
      <div>
        <div class="order-id">Order <span>#<%=o.getOrder_id()%></span></div>
        <div class="order-date"><%=o.getOrder_date()%> · <%=(pay != null ? pay.getPayment_method() : "—")%></div>
      </div>
      <span class="status-pill <%=statusClass%>"><%=status%></span>
    </div>

    <% for (CartItem item : items) {
        Product p = productLookup.get(item.getProduct_id());
        if (p == null) continue;
        double lineTotal = p.getProduct_price().doubleValue() * item.getQuantity();
        orderTotal += lineTotal;
    %>
      <div class="item-row">
        <span><%=p.getProduct_name()%> × <%=item.getQuantity()%></span>
        <span>₹<%=String.format("%,.2f", lineTotal)%></span>
      </div>
    <% } %>

    <div class="order-total">
      <span>Total</span>
      <span>₹<%=String.format("%,.2f", orderTotal)%></span>
    </div>
  </div>
<%
    }
   }
%>

</div>
</body>
</html>
