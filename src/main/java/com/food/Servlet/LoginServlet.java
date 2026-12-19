package com.food.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.food.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    // SQL query to fetch user details using username
    String SELECT_QUERY = "SELECT * FROM user WHERE userName = ?";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Fetch username and password entered by the user
        String name = req.getParameter("username");
        String pswd = req.getParameter("password");
        // Fetch the hidden redirect parameter
        String redirectTarget = req.getParameter("redirect");

        // Get database connection
        Connection con = DBConnection.getConnection();

        try {

            // Create PreparedStatement to prevent SQL Injection
            PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

            // Set username in the SQL query
            pstmt.setString(1, name);

            // Execute the query
            ResultSet rs = pstmt.executeQuery();

            PrintWriter out = resp.getWriter();

            // Check whether the user exists
            if (rs.next()) {

                // Fetch the hashed password stored in the database
                String hashpswd = rs.getString("password");

                // Compare entered password with stored BCrypt hash
                if (BCrypt.checkpw(pswd, hashpswd)) {
                	
                	// Fetch userId from database (Adjust column name if it's "user_id" in your MySQL)
                    int userId = rs.getInt("userId");

                    // Create a session after successful login
                    HttpSession session = req.getSession();

                    // Store username in the session
                    session.setAttribute("username", name);
                    session.setAttribute("userId", userId);
                    
                 // Inside LoginServlet.java after password validation succeeds:
                    String userEmail = rs.getString("email"); // Ensure column name matches your user table
                    session.setAttribute("email", userEmail);

                    if ("cart".equalsIgnoreCase(redirectTarget)) {
                        resp.sendRedirect("Checkout.jsp"); // Or Checkout.jsp
                    } else {
                        resp.sendRedirect("callRestaurantServlet"); // Default Home Page
                    }

                } else {

                    // Password does not match
                    out.println("Wrong Password");
                }

            } else {

                // Username does not exist in the database
                out.println("User does not exist");
            }

            // Close database resources
            rs.close();
            pstmt.close();
            con.close();

        } catch (SQLException e) {

            // Print exception if any database error occurs
            e.printStackTrace();
        }
    }
}