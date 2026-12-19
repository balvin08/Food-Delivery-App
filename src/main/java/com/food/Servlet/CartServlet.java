package com.food.Servlet;

import java.io.IOException;

import com.food.DAOImplemention.MenuDAO_IMP;
import com.food.Model.Cart;
import com.food.Model.CartItem;
import com.food.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		HttpSession session = req.getSession();

		// Get existing cart from session
		Cart cart = (Cart) session.getAttribute("cart");

		// Get previously selected restaurant
		Integer restaurantId = (Integer) session.getAttribute("restaurantId");

		// Get current restaurant
		int newRestaurantId = Integer.parseInt(req.getParameter("restaurantId"));

		// Create a new cart if it doesn't exist or restaurant changes
		if (cart == null || restaurantId == null || restaurantId != newRestaurantId) {

			cart = new Cart();

			session.setAttribute("cart", cart);
			session.setAttribute("restaurantId", newRestaurantId);
		}

		// Get requested action
		String action = req.getParameter("action");

		if ("add".equals(action)) {

			addItemToCart(req, cart);

		} else if ("update".equals(action)) {

			updateItemToCart(req, cart);

		} else if ("delete".equals(action)) {

			deleteItemFromCart(req, cart);
		}

		// Redirect back to Cart Page
		resp.sendRedirect("CartPage.jsp");
	}

	// ================= ADD ITEM =================

	private void addItemToCart(HttpServletRequest req, Cart cart) {

		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		MenuDAO_IMP menuDAO = new MenuDAO_IMP();
		Menu menu = menuDAO.getMenu(menuId);

		if (menu != null) {

			CartItem cartItem = new CartItem(
					menu.getMenuId(),
					menu.getRestaurantId(),
					menu.getItemName(),
					menu.getPrice(),
					quantity,
					menu.getImage());

			cart.addItem(cartItem);
		}
	}

	// ================= UPDATE ITEM =================

	private void updateItemToCart(HttpServletRequest req, Cart cart) {

		int menuId = Integer.parseInt(req.getParameter("menuId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));

		cart.updateItem(menuId, quantity);
	}

	// ================= DELETE ITEM =================

	private void deleteItemFromCart(HttpServletRequest req, Cart cart) {

		int menuId = Integer.parseInt(req.getParameter("menuId"));

		cart.removeItem(menuId);
	}
}