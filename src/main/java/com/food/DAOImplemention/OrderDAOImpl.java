package com.food.DAOImplemention;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.Model.Order;
import com.food.Model.OrderItem;
import com.food.utility.DBConnection; // Replace with your DB Connection Class

public class OrderDAOImpl implements OrderDAO {

	@Override
	public int insertOrder(Order order) {
		int generatedOrderId = -1;
		String insertOrderQuery = "INSERT INTO `orders` (`user_id`, `restaurant_id`, `total_amount`, `status`, `payment_mode`, `delivery_address`) VALUES (?, ?, ?, ?, ?, ?)";
		String insertOrderItemQuery = "INSERT INTO `order_items` (`order_id`, `menu_id`, `item_name`, `quantity`, `item_price`, `total_price`) VALUES (?, ?, ?, ?, ?, ?)";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(insertOrderQuery,
						Statement.RETURN_GENERATED_KEYS)) {

			conn.setAutoCommit(false); // Enable Transaction Management

			// 1. Insert Master Order
			pstmt.setInt(1, order.getUserId());
			pstmt.setInt(2, order.getRestaurantId());
			pstmt.setDouble(3, order.getTotalAmount());
			pstmt.setString(4, order.getStatus());
			pstmt.setString(5, order.getPaymentMode());
			pstmt.setString(6, order.getDeliveryAddress());

			int affectedRows = pstmt.executeUpdate();

			if (affectedRows > 0) {
				ResultSet res = pstmt.getGeneratedKeys();
				if (res.next()) {
					generatedOrderId = res.getInt(1);
				}
			}

			// 2. Insert Detail Order Items
			if (generatedOrderId != -1 && order.getOrderItems() != null) {
				try (PreparedStatement itemStmt = conn.prepareStatement(insertOrderItemQuery)) {
					for (OrderItem item : order.getOrderItems()) {
						itemStmt.setInt(1, generatedOrderId);
						itemStmt.setInt(2, item.getMenuId());
						itemStmt.setString(3, item.getItemName());
						itemStmt.setInt(4, item.getQuantity());
						itemStmt.setDouble(5, item.getItemPrice());
						itemStmt.setDouble(6, item.getTotalPrice());
						itemStmt.addBatch();
					}
					itemStmt.executeBatch();
				}
			}

			conn.commit(); // Commit Transaction
		} catch (Exception e) {
			e.printStackTrace();
		}

		return generatedOrderId;
	}

	@Override
	public List<Order> getOrdersByUserId(int userId) {
		List<Order> orderList = new ArrayList<>();
		String query = "SELECT * FROM `orders` WHERE `user_id` = ? ORDER BY `created_date` DESC";

		try (Connection conn = DBConnection.getConnection();
				PreparedStatement stmt = conn.prepareStatement(query)) {

			stmt.setInt(1, userId);
			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {
				Order order = new Order();
				order.setOrderId(rs.getInt("order_id"));
				order.setUserId(rs.getInt("user_id"));
				order.setRestaurantId(rs.getInt("restaurant_id"));
				order.setTotalAmount(rs.getDouble("total_amount"));
				order.setStatus(rs.getString("status"));
				order.setPaymentMode(rs.getString("payment_mode"));
				order.setDeliveryAddress(rs.getString("delivery_address"));
				order.setCreatedDate(rs.getTimestamp("created_date"));

				// Fetch child items for this order
				order.setOrderItems(getOrderItemsByOrderId(order.getOrderId(), conn));

				orderList.add(order);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return orderList;
	}

	private List<OrderItem> getOrderItemsByOrderId(int orderId, Connection conn) {
		List<OrderItem> items = new ArrayList<>();
		String query = "SELECT * FROM `order_items` WHERE `order_id` = ?";

		try (PreparedStatement stmt = conn.prepareStatement(query)) {
			stmt.setInt(1, orderId);
			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {
				OrderItem item = new OrderItem();
				item.setOrderItemId(rs.getInt("order_item_id"));
				item.setOrderId(rs.getInt("order_id"));
				item.setMenuId(rs.getInt("menu_id"));
				item.setItemName(rs.getString("item_name"));
				item.setQuantity(rs.getInt("quantity"));
				item.setItemPrice(rs.getDouble("item_price"));
				item.setTotalPrice(rs.getDouble("total_price"));
				items.add(item);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return items;
	}

	@Override
	public Order getOrderById(int orderId) {
		// Implementation if needed for single order details page
		return null;
	}
}