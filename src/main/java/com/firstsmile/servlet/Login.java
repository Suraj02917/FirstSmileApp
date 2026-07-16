package com.firstsmile.servlet;

import java.io.IOException;

import com.firstsmile.dao.UserDAO;
import com.firstsmile.daoimpl.UserDAOImpl;
import com.firstsmile.dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class Login extends HttpServlet {
 @Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	UserDAO udao=new UserDAOImpl();
	User user=udao.getUserByMailAndPassword(req.getParameter("email"), req.getParameter("password"));

	if(user!=null) {
		
		HttpSession session=req.getSession();
		session.setAttribute("user", user);
		if(user.getEmail().equals("suraj@gmail.com")) {
			resp.sendRedirect("admin.jsp");
		}
		else {
			resp.sendRedirect("dashboard.jsp");
		}
	}
	else {
		req.setAttribute("user", "User doesn'exist");
		req.getRequestDispatcher("register.jsp").forward(req, resp);
	}
}
}
