package com.food.DAO;

import java.util.List;
import com.food.Model.Order;

public interface OrderDAO {
	int insertOrder(Order order);

	List<Order> getOrdersByUserId(int userId);

	Order getOrderById(int orderId);
}