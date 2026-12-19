package com.food.Servlet;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.DAOImplemention.OrderDAOImpl;
import com.food.Model.Cart;
import com.food.Model.CartItem;
import com.food.Model.Order;
import com.food.Model.OrderItem;
import com.food.utility.EmailUtility; // Import EmailUtility

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession();

		Cart cart = (Cart) session.getAttribute("cart");
		Integer userId = (Integer) session.getAttribute("userId"); // Assume userId set during login
		Integer restaurantId = (Integer) session.getAttribute("restaurantId");

		if (userId == null) {
			session.setAttribute("errorMessage", "Please log in first to complete your order.");
			response.sendRedirect("login.jsp?redirect=checkout");
			return; // Stop further execution of this servlet
		}

		String fullName = request.getParameter("fullName");
		String mobileNumber = request.getParameter("mobileNumber");
		String deliveryAddress = request.getParameter("deliveryAddress");
		String paymentMode = request.getParameter("paymentMode");
		
		// Fetch user email stored in session during login
        String userEmail = (String) session.getAttribute("email");

        // --- DEBUG PRINTS IN TOMCAT CONSOLE ---
//        System.out.println("==========================================");
//        System.out.println("DEBUG OrderServlet: Logged-in User Email = " + userEmail);
//        System.out.println("DEBUG OrderServlet: Recipient Name = " + fullName);
//        System.out.println("==========================================");

        // FALLBACK: If userEmail is null, use your test email so it doesn't skip
        if (userEmail == null || userEmail.trim().isEmpty()) {
            userEmail = "balvinsingh0808@gmail.com"; 
            System.out.println("WARNING: Session email was null! Using fallback: " + userEmail);
        }

		if (cart != null && !cart.getItems().isEmpty()) {
			double subtotal = 0;
			List<OrderItem> orderItemsList = new ArrayList<>();

			for (CartItem item : cart.getItems().values()) {
				subtotal += item.getTotalPrice();
				OrderItem orderItem = new OrderItem(item.getMenuId(), item.getName(), item.getQuantity(),
						item.getPrice(), item.getTotalPrice());
				orderItemsList.add(orderItem);
			}

			double grandTotal = subtotal + 25.0 + 27.92; // Including Delivery Fee & Tax

			Order order = new Order(userId, restaurantId != null ? restaurantId : 1, grandTotal, "Order Placed",
					paymentMode, deliveryAddress, (new Timestamp(System.currentTimeMillis())));
			order.setOrderItems(orderItemsList);

			OrderDAO orderDAO = new OrderDAOImpl();
			int generatedOrderId = orderDAO.insertOrder(order);
			
			// FIX 1: Set the generated order ID back into the order object!
			order.setOrderId(generatedOrderId);

			// FIX 2: Trigger Asynchronous Email Confirmation
            System.out.println("DEBUG OrderServlet: Triggering EmailUtility now...");
            EmailUtility.sendOrderConfirmationEmailAsync(userEmail, fullName, order);

			// Clear session cart after DB insert
			session.removeAttribute("cart");

			// Attach Generated Order ID for success page
			request.setAttribute("orderId", generatedOrderId);
			request.getRequestDispatcher("OrderSucessPage.jsp").forward(request, response);
		} else {
			response.sendRedirect("CartPage.jsp");
		}
	}
}	