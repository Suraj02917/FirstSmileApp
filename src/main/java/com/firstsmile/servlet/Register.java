package com.firstsmile.servlet;

import java.io.IOException;

import com.firstsmile.dao.UserDAO;
import com.firstsmile.daoimpl.UserDAOImpl;
import com.firstsmile.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class Register extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		User user = new User();
		UserDAO udao = new UserDAOImpl();
		
		user.setName(req.getParameter("name"));
		user.setEmail(req.getParameter("email"));
		user.setPassword(req.getParameter("password"));
		user.setPhone(req.getParameter("phone"));
		user.setLocation(req.getParameter("location"));
		
		udao.addUser(user);
		
		req.setAttribute("signupSuccess", "Account created!");
		req.getRequestDispatcher("register.jsp").forward(req, resp);

	}
}
