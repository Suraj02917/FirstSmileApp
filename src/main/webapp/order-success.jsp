<%@page import="com.firstsmile.dto.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="true"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String orderId = request.getParameter("orderId");
    String total = request.getParameter("total");
    double totalVal = 0.0;
    try { totalVal = Double.parseDouble(total); } catch (Exception e) { /* leave 0.0 */ }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FirstSmile | Order Confirmed</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:'Poppins',sans-serif;}
body{
  min-height:100vh; display:flex; align-items:center; justify-content:center;
  background:linear-gradient(135deg,#ffffff,#fff7fb,#f2fcff);
  padding:20px;
}
.card{
  background:white; border-radius:32px; box-shadow:0 20px 50px rgba(0,0,0,.08);
  padding:50px 44px; text-align:center; max-width:420px; width:100%;
  animation:pop .5s cubic-bezier(.16,1,.3,1);
}
@keyframes pop{ from{opacity:0; transform:scale(.9) translateY(14px);} to{opacity:1; transform:scale(1) translateY(0);} }
.check{
  width:88px; height:88px; border-radius:50%; margin:0 auto 20px;
  background:linear-gradient(135deg,#27c98a,#1fdc9d);
  display:flex; align-items:center; justify-content:center;
  font-size:42px; color:white;
  box-shadow:0 14px 35px rgba(39,201,138,.35);
}
h1{ font-size:24px; color:#333; margin-bottom:8px; }
p{ color:#777; font-size:14px; line-height:1.6; margin-bottom:6px; }
.order-id{ font-weight:700; color:#ff4d9e; }
.total{ font-size:22px; font-weight:700; color:#1e2a38; margin:18px 0; }
a.back{
  display:inline-block; margin-top:10px; padding:14px 32px; border-radius:40px;
  background:linear-gradient(90deg,#ff82b6,#ff4d9e); color:white;
  font-weight:600; font-size:14.5px; text-decoration:none;
  box-shadow:0 10px 25px rgba(255,82,158,.3);
}
</style>
</head>
<body>
  <div class="card">
    <div class="check">✓</div>
    <h1>Order Placed! 🎉</h1>
    <p>Thanks, <%=user.getName()%> — your order <span class="order-id">#<%=orderId%></span> has been confirmed.</p>
    <div class="total">₹<%=String.format("%,.2f", totalVal)%></div>
    <a class="back" href="dashboard.jsp">Continue Shopping</a>
  </div>
</body>
</html>
