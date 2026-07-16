<%@page import="com.firstsmile.dto.User"%>
<%@page import="com.firstsmile.dto.Product"%>
<%@page import="com.firstsmile.dao.ProductDAO"%>
<%@page import="com.firstsmile.daoimpl.ProductDAOImpl"%>
<%@page import="com.firstsmile.dto.Image"%>
<%@page import="com.firstsmile.dao.ImageDAO"%>
<%@page import="com.firstsmile.daoimpl.ImageDAOImpl"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="true"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    @SuppressWarnings("unchecked")
    Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
    if (cart == null) cart = new HashMap<Integer, Integer>();

    ProductDAO pdao = new ProductDAOImpl();
    ImageDAO idao = new ImageDAOImpl();
    List<Product> allProducts = pdao.getAllProducts();

    // productId -> Product lookup (no getProductById confirmed on ProductDAO,
    // so build the map from getAllProducts() the same way admin.jsp does).
    Map<Integer, Product> productLookup = new HashMap<Integer, Product>();
    for (Product p : allProducts) {
        productLookup.put(p.getProduct_id(), p);
    }

    double grandTotal = 0.0;
    int totalItems = 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FirstSmile | Your Cart</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>
*, *::before, *::after { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins',sans-serif; }

:root {
  --pink: #ff82b6; --pink-dark: #ff4d9e; --cyan: #12c7ff;
  --green: #27c98a; --red: #ff6b81; --bg: #f4f7fc;
  --card-r: 20px; --shadow: 0 8px 28px rgba(0,0,0,.07);
  --txt-dark: #1e2a38; --txt-mid: #5a6a7e; --txt-light: #9aaabb;
  --border: #eaeff6;
}

body { background: var(--bg); color: var(--txt-dark); min-height:100vh; }
a { text-decoration:none; color:inherit; }
button { cursor:pointer; border:none; outline:none; font-family:'Poppins',sans-serif; }

.topbar {
  background: white;
  border-bottom: 1.5px solid var(--border);
  padding: 18px 32px;
  display: flex; align-items: center; gap: 14px;
}

.back-link {
  font-size: 13.5px; font-weight: 600; color: var(--txt-mid);
  display: flex; align-items: center; gap: 6px;
}
.back-link:hover { color: var(--pink-dark); }

.topbar-title { font-size: 19px; font-weight: 700; flex: 1; }
.topbar-title span { color: var(--pink-dark); }

.page-wrap {
  max-width: 1000px;
  margin: 32px auto;
  padding: 0 24px 60px;
  display: grid;
  grid-template-columns: 1fr 340px;
  gap: 26px;
  align-items: start;
}

.cart-panel, .summary-panel {
  background: white;
  border-radius: var(--card-r);
  box-shadow: var(--shadow);
  padding: 24px;
}

.cart-panel h2, .summary-panel h2 { font-size: 17px; margin-bottom: 18px; }

.cart-row {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px 0;
  border-bottom: 1.5px solid var(--border);
}
.cart-row:last-child { border-bottom: none; }

.cart-img {
  width: 72px; height: 72px;
  border-radius: 14px;
  background: linear-gradient(145deg,#fff8fb,#f5f8ff);
  display: flex; align-items:center; justify-content:center;
  overflow: hidden;
  flex-shrink: 0;
}
.cart-img img { width:100%; height:100%; object-fit:contain; padding:6px; }

.cart-info { flex: 1; min-width: 0; }
.cart-name { font-size: 13.5px; font-weight: 600; margin-bottom: 3px;
  overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.cart-brand { font-size: 11px; color: var(--pink-dark); font-weight: 600; text-transform: uppercase; }
.cart-price { font-size: 13px; color: var(--txt-mid); margin-top: 4px; }

.qty-form { display: flex; align-items: center; gap: 8px; }

.qty-btn {
  width: 28px; height: 28px;
  border-radius: 8px;
  background: #f4f7fc;
  border: 1.5px solid var(--border);
  font-size: 15px; font-weight: 700; color: var(--txt-mid);
  display: flex; align-items:center; justify-content:center;
}
.qty-btn:hover { border-color: var(--pink); color: var(--pink-dark); }

.qty-val { font-size: 14px; font-weight: 600; min-width: 18px; text-align:center; }

.line-total { font-size: 14.5px; font-weight: 700; color: var(--pink-dark); min-width: 90px; text-align: right; }

.remove-btn {
  background: none; color: var(--txt-light); font-size: 18px;
  padding: 4px;
}
.remove-btn:hover { color: var(--red); }

.summary-row {
  display: flex; justify-content: space-between;
  font-size: 13.5px; color: var(--txt-mid);
  margin-bottom: 12px;
}
.summary-row.total {
  font-size: 17px; font-weight: 700; color: var(--txt-dark);
  border-top: 1.5px solid var(--border);
  padding-top: 14px; margin-top: 10px;
}

.checkout-btn {
  width: 100%;
  margin-top: 18px;
  padding: 14px;
  border-radius: 40px;
  background: linear-gradient(90deg, var(--pink), var(--pink-dark));
  color: white; font-size: 15px; font-weight: 600;
  box-shadow: 0 10px 25px rgba(255,82,158,.3);
}
.checkout-btn:disabled { opacity: .5; cursor: not-allowed; box-shadow:none; }

.empty-cart {
  text-align: center;
  padding: 60px 20px;
  color: var(--txt-light);
}
.empty-cart .big-emoji { font-size: 56px; margin-bottom: 14px; }
.empty-cart a {
  display: inline-block; margin-top: 16px;
  padding: 12px 28px; border-radius: 40px;
  background: linear-gradient(90deg, var(--pink), var(--pink-dark));
  color: white; font-weight: 600; font-size: 13.5px;
}

@media (max-width: 760px) {
  .page-wrap { grid-template-columns: 1fr; }
}
</style>
</head>
<body>

<header class="topbar">
  <a class="back-link" href="dashboard.jsp">← Back to Shop</a>
  <div class="topbar-title">Your <span>Cart</span></div>
</header>

<div class="page-wrap">

  <div class="cart-panel">
    <h2>Items <%= cart.isEmpty() ? "" : "(" + cart.size() + ")" %></h2>

    <% if (cart.isEmpty()) { %>
      <div class="empty-cart">
        <div class="big-emoji">🛒</div>
        <p>Your cart is empty.</p>
        <a href="dashboard.jsp">Continue Shopping</a>
      </div>
    <% } else {
        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            int productId = entry.getKey();
            int qty = entry.getValue();
            Product p = productLookup.get(productId);
            if (p == null) continue; // product removed/deleted since being added

            Image img = idao.getImageById(p.getImage_id());
            double lineTotal = p.getProduct_price().doubleValue() * qty;
            grandTotal += lineTotal;
            totalItems += qty;
    %>
      <div class="cart-row">
        <div class="cart-img">
          <img src="<%=(img != null ? img.getFile_path() : "")%>" alt="<%=p.getProduct_name()%>">
        </div>
        <div class="cart-info">
          <div class="cart-brand"><%=p.getBrand()%></div>
          <div class="cart-name"><%=p.getProduct_name()%></div>
          <div class="cart-price">₹<%=p.getProduct_price()%> each</div>
        </div>

        <form class="qty-form" action="CartServlet" method="POST">
          <input type="hidden" name="productId" value="<%=productId%>">
          <button class="qty-btn" type="submit" name="action" value="decrement">−</button>
          <span class="qty-val"><%=qty%></span>
        </form>
        <form class="qty-form" action="CartServlet" method="POST">
          <input type="hidden" name="productId" value="<%=productId%>">
          <button class="qty-btn" type="submit" name="action" value="increment">+</button>
        </form>

        <div class="line-total">₹<%=String.format("%,.2f", lineTotal)%></div>

        <form action="CartServlet" method="POST">
          <input type="hidden" name="productId" value="<%=productId%>">
          <input type="hidden" name="action" value="remove">
          <button class="remove-btn" type="submit" title="Remove">✕</button>
        </form>
      </div>
    <%
        }
       }
    %>
  </div>

  <div class="summary-panel">
    <h2>Order Summary</h2>
    <div class="summary-row"><span>Items</span><span><%=totalItems%></span></div>
    <div class="summary-row"><span>Delivery</span><span><%= grandTotal > 0 ? "Free" : "—" %></span></div>
    <div class="summary-row total"><span>Total</span><span>₹<%=String.format("%,.2f", grandTotal)%></span></div>

    <!-- Checkout wiring (creating the Orders + Payment rows) isn't hooked
         up yet — that needs a CheckoutServlet that calls OrdersDAO.addOrders()
         and PaymentDAO.addPayment() together. Say the word and I'll wire
         it up next. -->
    <button class="checkout-btn" <%= cart.isEmpty() ? "disabled" : "" %>>
      Proceed to Checkout
    </button>
  </div>

</div>

</body>
</html>
