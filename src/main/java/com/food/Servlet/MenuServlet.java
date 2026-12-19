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

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

    	Integer rID = Integer.parseInt(req.getParameter("restaurantId"));	//getting from URL because of <a href="MenuServlet?restaurantId=<%=restaurant.getRestaurantId() in rest.jsp>

        // Fetch Menu
        MenuDAO_IMP menuDAO = new MenuDAO_IMP();
        List<Menu> allMenuByRestaurant = menuDAO.getAllMenuByRestaurant(rID);
       

        // Fetch Restaurant(to display at top of every specific restaurantName)
        RestaurantDAO_IMP restaurantDAO = new RestaurantDAO_IMP();
        Restaurant restaurant = restaurantDAO.getRestaurant(rID);

        // Send data to Menu JSP
        req.setAttribute("allMenuByRestaurant", allMenuByRestaurant);
        req.setAttribute("restaurant", restaurant);

        RequestDispatcher rd = req.getRequestDispatcher("Menu.jsp");
        rd.forward(req, resp);
        
    }
}