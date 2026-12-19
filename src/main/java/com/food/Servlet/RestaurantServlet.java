package com.food.Servlet;

import java.io.IOException;
import java.util.List;

import com.food.DAOImplemention.MenuDAO_IMP;
import com.food.DAOImplemention.RestaurantDAO_IMP;
import com.food.Model.Menu;
import com.food.Model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/callRestaurantServlet")
public class RestaurantServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		RestaurantDAO_IMP rest = new RestaurantDAO_IMP();
		List<Restaurant> allRestaurant = rest.getAllRestaurant();

		// to get all menu items
		MenuDAO_IMP menuDAO = new MenuDAO_IMP();
		List<Menu> allMenu = menuDAO.getAllMenu();

		req.setAttribute("allRestaurant", allRestaurant);
		req.setAttribute("allMenu", allMenu);

		RequestDispatcher rd = req.getRequestDispatcher("Restaurant.jsp");
		rd.forward(req, resp);

	}
}
