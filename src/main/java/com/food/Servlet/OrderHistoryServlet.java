package com.food.Servlet;

import java.io.IOException;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.DAOImplemention.OrderDAOImpl;
import com.food.Model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrderHistoryServlet")
public class OrderHistoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();

        // 1. Fetch the logged-in user's ID from session
        Integer userId = (Integer) session.getAttribute("userId");

        // 2. Security Check: Redirect to login if user is not authenticated
        if (userId == null) {
            session.setAttribute("errorMessage", "Please log in to view your order history.");
            response.sendRedirect("login.jsp?redirect=history");
            return;
        }

        try {
            // 3. Query the database for this user's order history
            OrderDAO orderDAO = new OrderDAOImpl();
            List<Order> orderList = orderDAO.getOrdersByUserId(userId);

            // 4. Attach the order list to the request scope
            request.setAttribute("orderList", orderList);

            // 5. Forward request & response to the JSP view
            request.getRequestDispatcher("OrderHistoryPage.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                "Unable to retrieve order history at this time.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Delegate any POST requests to doGet for consistency
        doGet(request, response);
    }
}