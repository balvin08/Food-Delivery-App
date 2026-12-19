package com.food.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.food.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegistrationServlet extends HttpServlet {

	public static final String INSERT_QUERY = "INSERT INTO user (userName, email, password , address , role ) VALUES (?, ?, ?, ?, ?)";

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");

		String email = req.getParameter("email");

		String password = req.getParameter("password");

		String address = req.getParameter("address");

		String role = req.getParameter("role");

		String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(12));

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);

			pstmt.setString(1, name);
			pstmt.setString(2, email);
			pstmt.setString(3, hashpw);
			pstmt.setString(4, address);
			pstmt.setString(5, role);

			int rows = pstmt.executeUpdate();
			if (rows > 0) {
				resp.sendRedirect("login.jsp");
			} else {
				resp.getWriter().println("Registration Failed");
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}
}
