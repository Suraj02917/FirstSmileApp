<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FirstSmile | Admin Dashboard</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:'Poppins',sans-serif;
}

body{
  min-height:100vh;
  overflow-x:hidden;
  background:linear-gradient(135deg,#ffffff,#fff7fb,#f2fcff);
  position:relative;
  padding:20px;
}

.circle{
  position:fixed;
  border-radius:50%;
  opacity:.3;
  animation:float 7s ease-in-out infinite;
  pointer-events:none;
  z-index:0;
}

.c1{ width:170px; height:170px; background:#7de3ff; top:-60px; left:-60px; }
.c2{ width:130px; height:130px; background:#ffc8df; bottom:-40px; right:80px; animation-delay:1s; }
.c3{ width:90px; height:90px; background:#ffe8a8; right:250px; top:120px; animation-delay:2s; }
.c4{ width:60px; height:60px; background:#c8ffd4; left:120px; bottom:60px; animation-delay:1.6s; }
.c5{ width:45px; height:45px; background:#d8c8ff; right:60px; top:260px; animation-delay:.5s; }

@keyframes float{
  0%,100%{ transform:translateY(0px) translateX(0px); }
  50%{ transform:translateY(-18px) translateX(6px); }
}

.wrap{
  max-width:1200px;
  margin:0 auto;
  position:relative;
  z-index:1;
}

/* ---------- Top bar ---------- */
.topbar{
  display:flex;
  align-items:center;
  justify-content:space-between;
  background:rgba(255,255,255,.6);
  backdrop-filter:blur(20px);
  border-radius:24px;
  padding:18px 28px;
  box-shadow:0 14px 35px rgba(0,0,0,.06);
  margin-bottom:24px;
  opacity:0;
  transform:translateY(-16px);
  animation:cardIn .7s cubic-bezier(.16,1,.3,1) forwards;
}

@keyframes cardIn{
  to{ opacity:1; transform:translateY(0) scale(1); }
}

.logo{
  font-size:26px;
  font-weight:700;
  display:flex;
  align-items:center;
  gap:2px;
}

.logo span:nth-child(1){ color:#ff82b6; }
.logo span:nth-child(2){ color:#12c7ff; }

.logo .emoji-inline{
  display:inline-block;
  animation:wiggle 3s ease-in-out infinite;
  margin-left:4px;
}

@keyframes wiggle{
  0%,100%{ transform:rotate(0deg); }
  10%{ transform:rotate(12deg); }
  20%{ transform:rotate(-8deg); }
  30%{ transform:rotate(0deg); }
}

.admin-badge{
  font-size:11px;
  font-weight:600;
  color:#ff4d9e;
  background:#fff0f6;
  border:1px solid #ffd6e6;
  padding:3px 10px;
  border-radius:20px;
  margin-left:10px;
  letter-spacing:.5px;
}

.topbar-right{
  display:flex;
  align-items:center;
  gap:16px;
}

.admin-chip{
  display:flex;
  align-items:center;
  gap:10px;
  background:#f7f9fc;
  padding:6px 14px 6px 6px;
  border-radius:30px;
}

.admin-avatar{
  width:32px;
  height:32px;
  border-radius:50%;
  background:linear-gradient(135deg,#ff82b6,#ff4d9e);
  display:flex;
  align-items:center;
  justify-content:center;
  color:white;
  font-weight:700;
  font-size:13px;
}

.admin-name{
  font-size:13.5px;
  color:#555;
  font-weight:500;
}

.logout-btn{
  border:none;
  background:linear-gradient(90deg,#ff82b6,#ff4d9e);
  color:white;
  font-size:13.5px;
  font-weight:600;
  padding:10px 20px;
  border-radius:30px;
  cursor:pointer;
  box-shadow:0 8px 20px rgba(255,82,158,.3);
  transition:transform .25s, box-shadow .25s;
}

.logout-btn:hover{
  transform:translateY(-2px);
  box-shadow:0 12px 26px rgba(255,82,158,.4);
}

/* ---------- Page heading ---------- */
.page-head{
  margin-bottom:22px;
  opacity:0;
  animation:fadeUp .7s ease forwards .1s;
}

@keyframes fadeUp{
  from{ opacity:0; transform:translateY(10px); }
  to{ opacity:1; transform:translateY(0); }
}

.page-head h1{
  font-size:28px;
  color:#444;
  margin-bottom:4px;
}

.page-head p{
  color:#777;
  font-size:14.5px;
}

/* ---------- Stat cards ---------- */
.stats-grid{
  display:grid;
  grid-template-columns:repeat(4,1fr);
  gap:20px;
  margin-bottom:24px;
}

.stat-card{
  background:rgba(255,255,255,.6);
  backdrop-filter:blur(20px);
  border-radius:22px;
  padding:24px;
  box-shadow:0 14px 35px rgba(0,0,0,.06);
  position:relative;
  overflow:hidden;
  opacity:0;
  transform:translateY(20px);
  animation:fadeUp .6s ease forwards;
  transition:transform .3s, box-shadow .3s;
}

.stat-card:hover{
  transform:translateY(-6px);
  box-shadow:0 20px 45px rgba(0,0,0,.1);
}

.stat-card:nth-child(1){ animation-delay:.15s; }
.stat-card:nth-child(2){ animation-delay:.25s; }
.stat-card:nth-child(3){ animation-delay:.35s; }
.stat-card:nth-child(4){ animation-delay:.45s; }

.stat-icon{
  width:46px;
  height:46px;
  border-radius:14px;
  display:flex;
  align-items:center;
  justify-content:center;
  font-size:22px;
  margin-bottom:16px;
}

.stat-card.users .stat-icon{ background:linear-gradient(135deg,#7de3ff,#12c7ff); }
.stat-card.products .stat-icon{ background:linear-gradient(135deg,#ffe8a8,#ffb648); }
.stat-card.orders .stat-icon{ background:linear-gradient(135deg,#d8c8ff,#a78bfa); }
.stat-card.revenue .stat-icon{ background:linear-gradient(135deg,#c8ffd4,#27c98a); }

.stat-label{
  font-size:13px;
  color:#888;
  font-weight:500;
  margin-bottom:6px;
}

.stat-value{
  font-size:28px;
  font-weight:700;
  color:#333;
}

.stat-trend{
  font-size:12px;
  color:#27c98a;
  font-weight:600;
  margin-top:8px;
  display:flex;
  align-items:center;
  gap:4px;
}

.stat-trend.neutral{ color:#9aa3b2; }

/* ---------- Activity / table card ---------- */
.panel{
  background:rgba(255,255,255,.6);
  backdrop-filter:blur(20px);
  border-radius:24px;
  padding:28px;
  box-shadow:0 14px 35px rgba(0,0,0,.06);
  opacity:0;
  transform:translateY(20px);
  animation:fadeUp .7s ease forwards .5s;
}

.panel-head{
  display:flex;
  align-items:center;
  justify-content:space-between;
  margin-bottom:20px;
}

.panel-head h2{
  font-size:19px;
  color:#444;
}

.panel-head p{
  font-size:13px;
  color:#888;
  margin-top:3px;
}

.view-all{
  font-size:13px;
  font-weight:600;
  color:#12c7ff;
  text-decoration:none;
  position:relative;
}

.view-all::after{
  content:"";
  position:absolute;
  left:0; bottom:-3px;
  width:0%;
  height:1.5px;
  background:#12c7ff;
  transition:width .25s;
}

.view-all:hover::after{ width:100%; }

table{
  width:100%;
  border-collapse:collapse;
}

thead th{
  text-align:left;
  font-size:12px;
  text-transform:uppercase;
  letter-spacing:.5px;
  color:#9aa3b2;
  font-weight:600;
  padding:0 14px 12px 14px;
  border-bottom:1.5px solid #f0f2f7;
}

tbody td{
  padding:14px;
  font-size:13.5px;
  color:#555;
  border-bottom:1px solid #f5f6fa;
}

tbody tr{
  transition:background .2s;
}

tbody tr:hover{
  background:#fbfcfe;
}

tbody tr:last-child td{
  border-bottom:none;
}

.cust-cell{
  display:flex;
  align-items:center;
  gap:10px;
}

.cust-avatar{
  width:32px;
  height:32px;
  border-radius:50%;
  background:linear-gradient(135deg,#ffc8df,#ff82b6);
  display:flex;
  align-items:center;
  justify-content:center;
  color:white;
  font-weight:700;
  font-size:12px;
  flex-shrink:0;
}

.cust-name{
  font-weight:600;
  color:#444;
  font-size:13.5px;
}

.order-id{
  color:#9aa3b2;
  font-size:12px;
}

.badge{
  display:inline-block;
  font-size:11.5px;
  font-weight:600;
  padding:5px 12px;
  border-radius:20px;
}

.badge.delivered{ background:#e8fbf2; color:#1fae7a; }
.badge.pending{ background:#fff8e6; color:#c98a10; }
.badge.processing{ background:#eaf6ff; color:#1291c9; }
.badge.cancelled{ background:#fff0f3; color:#e0405c; }
.badge.shipped{ background:#f1ecff; color:#7c5cd6; }

.amount{
  font-weight:600;
  color:#333;
}

.empty-state{
  text-align:center;
  padding:50px 20px;
  color:#9aa3b2;
}

.empty-state .emoji{
  font-size:44px;
  display:block;
  margin-bottom:12px;
  animation:none;
}

@media(max-width:1000px){
  .stats-grid{ grid-template-columns:repeat(2,1fr); }
}

@media(max-width:640px){
  .stats-grid{ grid-template-columns:1fr; }
  .topbar{ flex-direction:column; gap:14px; align-items:flex-start; }
  .topbar-right{ width:100%; justify-content:space-between; }
  table{ font-size:12px; }
  thead{ display:none; }
  tbody td{ display:block; padding:6px 14px; }
  tbody tr{ display:block; padding:12px 0; border-bottom:1px solid #f0f2f7; }
}

</style>
</head>

<body>

<div class="circle c1"></div>
<div class="circle c2"></div>
<div class="circle c3"></div>
<div class="circle c4"></div>
<div class="circle c5"></div>

<%
  // -----------------------------------------------------------------
  // Expected request attributes (set by an AdminServlet before it
  // forwards to this page). Falls back to demo values so the page
  // still renders standalone while you wire up the servlet/DAOs.
  //
  //   totalUsers      -> Integer / Long
  //   totalProducts   -> Integer / Long
  //   totalOrders     -> Integer / Long
  //   totalRevenue    -> Double  (raw amount, formatted below)
  //   recentOrders    -> List<Order>  where Order has getters:
  //                        getOrderId(), getCustomerName(),
  //                        getStatus(), getTotalAmount(), getOrderDate()
  //                      (adjust the getter calls below to match your
  //                       actual Order model if names differ)
  //   adminName       -> String (logged-in admin's display name)
  // -----------------------------------------------------------------

  Object usersAttr    = request.getAttribute("totalUsers");
  Object productsAttr = request.getAttribute("totalProducts");
  Object ordersAttr   = request.getAttribute("totalOrders");
  Object revenueAttr  = request.getAttribute("totalRevenue");
  Object adminNameAttr= request.getAttribute("adminName");
  List<?> recentOrders = (List<?>) request.getAttribute("recentOrders");

  long totalUsers    = usersAttr    != null ? Long.parseLong(usersAttr.toString())    : 0L;
  long totalProducts = productsAttr != null ? Long.parseLong(productsAttr.toString()) : 0L;
  long totalOrders   = ordersAttr   != null ? Long.parseLong(ordersAttr.toString())   : 0L;
  double totalRevenue = revenueAttr != null ? Double.parseDouble(revenueAttr.toString()) : 0.0;
  String adminName = adminNameAttr != null ? adminNameAttr.toString() : "Admin";

  NumberFormat inr = NumberFormat.getCurrencyInstance(new Locale("en","IN"));
  String revenueFormatted = inr.format(totalRevenue);

  String adminInitial = adminName.length() > 0 ? adminName.substring(0,1).toUpperCase() : "A";
%>

<div class="wrap">

  <!-- ---------- Top bar ---------- -->
  <div class="topbar">
    <div class="logo">
      <span>First</span><span>Smile</span><span class="emoji-inline">😊</span>
      <span class="admin-badge">ADMIN</span>
    </div>

    <div class="topbar-right">
      <div class="admin-chip">
        <div class="admin-avatar"><%= adminInitial %></div>
        <span class="admin-name"><%= adminName %></span>
      </div>
      <form action="<%=request.getContextPath()%>/logout" method="POST" style="margin:0;">
        <button class="logout-btn" type="submit">Logout</button>
      </form>
    </div>
  </div>

  <!-- ---------- Heading ---------- -->
  <div class="page-head">
    <h1>Dashboard Overview</h1>
    <p>Here's what's happening with FirstSmile today.</p>
  </div>

  <!-- ---------- Stat cards ---------- -->
  <div class="stats-grid">

    <div class="stat-card users">
      <div class="stat-icon">👤</div>
      <div class="stat-label">Total Users</div>
      <div class="stat-value"><%= totalUsers %></div>
      <div class="stat-trend neutral">Registered accounts</div>
    </div>

    <div class="stat-card products">
      <div class="stat-icon">🧸</div>
      <div class="stat-label">Total Products</div>
      <div class="stat-value"><%= totalProducts %></div>
      <div class="stat-trend neutral">Listed in catalog</div>
    </div>

    <div class="stat-card orders">
      <div class="stat-icon">📦</div>
      <div class="stat-label">Total Orders</div>
      <div class="stat-value"><%= totalOrders %></div>
      <div class="stat-trend neutral">All-time orders</div>
    </div>

    <div class="stat-card revenue">
      <div class="stat-icon">💰</div>
      <div class="stat-label">Total Revenue</div>
      <div class="stat-value"><%= revenueFormatted %></div>
      <div class="stat-trend neutral">All-time earnings</div>
    </div>

  </div>

  <!-- ---------- Recent Orders (activity feed) ---------- -->
  <div class="panel">
    <div class="panel-head">
      <div>
        <h2>Recent Orders</h2>
        <p>Latest activity from your storefront</p>
      </div>
      <a class="view-all" href="<%=request.getContextPath()%>/orders">View All →</a>
    </div>

    <%
      boolean hasOrders = recentOrders != null && recentOrders.size() > 0;
    %>

    <% if (hasOrders) { %>
      <table>
        <thead>
          <tr>
            <th>Order ID</th>
            <th>Customer</th>
            <th>Date</th>
            <th>Status</th>
            <th style="text-align:right;">Amount</th>
          </tr>
        </thead>
        <tbody>
          <%
            for (Object o : recentOrders) {
              // NOTE: reflection-free access assumes your Order class
              // exposes these getters. If your DAO's Order model uses
              // different method names, update the calls below to match.
              String orderId = "";
              String customerName = "";
              String status = "pending";
              String orderDate = "";
              String amountStr = "0";
              try {
                orderId       = String.valueOf(o.getClass().getMethod("getOrderId").invoke(o));
              } catch (Exception ex) { orderId = "-"; }
              try {
                customerName = String.valueOf(o.getClass().getMethod("getCustomerName").invoke(o));
              } catch (Exception ex) { customerName = "Unknown"; }
              try {
                status = String.valueOf(o.getClass().getMethod("getStatus").invoke(o));
              } catch (Exception ex) { status = "pending"; }
              try {
                orderDate = String.valueOf(o.getClass().getMethod("getOrderDate").invoke(o));
              } catch (Exception ex) { orderDate = "-"; }
              try {
                Object amt = o.getClass().getMethod("getTotalAmount").invoke(o);
                amountStr = inr.format(Double.parseDouble(String.valueOf(amt)));
              } catch (Exception ex) {
                try {
                  Object amt = o.getClass().getMethod("getAmount").invoke(o);
                  amountStr = inr.format(Double.parseDouble(String.valueOf(amt)));
                } catch (Exception ex2) { amountStr = "-"; }
              }

              String statusClass = "pending";
              String s = status == null ? "" : status.trim().toLowerCase();
              if (s.contains("deliver"))      statusClass = "delivered";
              else if (s.contains("process")) statusClass = "processing";
              else if (s.contains("ship"))    statusClass = "shipped";
              else if (s.contains("cancel"))  statusClass = "cancelled";
              else                            statusClass = "pending";

              String custInitial = customerName != null && customerName.length() > 0
                                    ? customerName.substring(0,1).toUpperCase() : "?";
          %>
          <tr>
            <td><span class="order-id">#<%= orderId %></span></td>
            <td>
              <div class="cust-cell">
                <div class="cust-avatar"><%= custInitial %></div>
                <span class="cust-name"><%= customerName %></span>
              </div>
            </td>
            <td><%= orderDate %></td>
            <td><span class="badge <%= statusClass %>"><%= status %></span></td>
            <td style="text-align:right;" class="amount"><%= amountStr %></td>
          </tr>
          <% } %>
        </tbody>
      </table>
    <% } else { %>
      <div class="empty-state">
        <span class="emoji">🗂️</span>
        No recent orders to show yet.
      </div>
    <% } %>

  </div>

</div>

</body>
</html>
