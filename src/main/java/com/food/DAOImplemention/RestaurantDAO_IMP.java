package com.food.DAOImplemention;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.RestaurantDAO;
import com.food.Model.Restaurant;
import com.food.utility.DBConnection;

public class RestaurantDAO_IMP implements RestaurantDAO {

	String Insert_Query = "INSERT INTO `Restaurant`( resName, cuisineType, deliveryTime, address, rating , image ) Values (?,?,?,?,?,?)";

	public void addRestaurant(Restaurant rest) {

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(Insert_Query);) {

			pstmt.setString(1, rest.getResName());
			pstmt.setString(2, rest.getCuisineType());
			pstmt.setInt(3, rest.getDeliveryTime());
			pstmt.setString(4, rest.getAddress());
			pstmt.setFloat(5, rest.getRating());
			pstmt.setString(6, rest.getImage());
			int i = pstmt.executeUpdate();
			if (i > 0) {
				System.out.println("Row Added Succesfull");
			} else {
				System.out.println("No Rows Added");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	public Restaurant getRestaurant(int restId) {
		String SELECT_QUERY = "SELECT * FROM Restaurant WHERE restaurantId = ?";
		Connection con = DBConnection.getConnection();

		Restaurant rest = null;

		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

			pstmt.setInt(1, restId);

			ResultSet res = pstmt.executeQuery();

			if (res.next()) {

				rest = new Restaurant();

				rest.setRestaurantId(res.getInt("restaurantId"));
				rest.setResName(res.getString("resName"));
				rest.setCuisineType(res.getString("cuisineType"));
				rest.setDeliveryTime(res.getInt("deliveryTime"));
				rest.setAddress(res.getString("address"));
				rest.setRating(res.getFloat("rating"));
				rest.setImage(res.getString("image"));;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return rest;

	}

	public void updateRestaurant(Restaurant rest) {
		String UPDATE_QUERY = "UPDATE Restaurant SET  resName = ?,cuisineType = ?, deliveryTime = ?, "
				+ "address = ?, rating =? WHERE restaurantId = ?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);

			pstmt.setString(1, rest.getResName());
			pstmt.setString(2, rest.getCuisineType());
			pstmt.setInt(3, rest.getDeliveryTime());
			pstmt.setString(4, rest.getAddress());
			pstmt.setFloat(5, rest.getRating());

			pstmt.setInt(6, rest.getRestaurantId());

			int i = pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	public void deleteRestaurant(int restId) {
		String DELETE_QUERY = "DELETE FROM Restaurant WHERE restaurantId = ?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);
			pstmt.setInt(1, restId);

			int res = pstmt.executeUpdate();
			if (res > 0) {
				System.out.println("Row Deleted");
			} else {
				System.err.println("No Rows Deleted");
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	public List<Restaurant> getAllRestaurant() {
		String SELECT_QUERY = "SELECT * FROM Restaurant";

		Connection con = DBConnection.getConnection();
		Restaurant rest = null;

		List<Restaurant> list = new ArrayList<Restaurant>();
		try {
			Statement stmt = con.createStatement();

			ResultSet res = stmt.executeQuery(SELECT_QUERY);
			while (res.next()) {
				rest = new Restaurant();
				rest.setRestaurantId(res.getInt("restaurantId"));
				rest.setResName(res.getString("resName"));
				rest.setCuisineType(res.getString("cuisineType"));
				rest.setDeliveryTime(res.getInt("deliveryTime"));
				rest.setAddress(res.getString("address"));
				rest.setRating(res.getFloat("rating"));
				rest.setImage(res.getString("image"));
				list.add(rest);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

}
