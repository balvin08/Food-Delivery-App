package com.food.DAOImplemention;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.MenuDAO;
import com.food.Model.Menu;
import com.food.utility.DBConnection;

public class MenuDAO_IMP implements MenuDAO {

	@Override
	public void addMenu(Menu menu) {
		final String INSERT_QUERY = "INSERT INTO `menu` (restaurantId, itemName, description, price, rating, image ,category) VALUES (?,?,?,?,?,?,?)";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);) {
			pstmt.setInt(1, menu.getRestaurantId());
			pstmt.setString(2, menu.getItemName());
			pstmt.setString(3, menu.getDescription());
			pstmt.setDouble(4, menu.getPrice());
			pstmt.setFloat(5, menu.getRating());
			pstmt.setString(6, menu.getImage());
			pstmt.setString(7, menu.getCategory());
			int i = pstmt.executeUpdate();
			if (i > 0) {
				System.out.println("Menu Item Added Successfully");
			} else {
				System.out.println("NO rows are added");
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public Menu getMenu(int menuId) {

		String SELECT_QUERY = "SELECT * FROM Menu WHERE menuId = ?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

			pstmt.setInt(1, menuId);

			ResultSet rs = pstmt.executeQuery();

			if (rs.next()) {

				Menu menu = new Menu();

				menu.setMenuId(rs.getInt("menuId"));
				menu.setRestaurantId(rs.getInt("restaurantId"));
				menu.setItemName(rs.getString("itemName"));
				menu.setDescription(rs.getString("description"));
				menu.setPrice(rs.getDouble("price"));
				menu.setRating(rs.getFloat("rating"));
				menu.setImage(rs.getString("image"));
				menu.setCategory(rs.getString("category"));

				return menu;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	@Override
	public void updateMenu(Menu menu) {

		String UPDATE_QUERY = "UPDATE Menu SET restaurantId=?, itemName=?, description=?, price=?, rating=?, image=?, category=? WHERE menuId=?";

		Connection con = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);

			pstmt.setInt(1, menu.getRestaurantId());
			pstmt.setString(2, menu.getItemName());
			pstmt.setString(3, menu.getDescription());
			pstmt.setDouble(4, menu.getPrice());
			pstmt.setFloat(5, menu.getRating());
			pstmt.setString(6, menu.getImage());
			pstmt.setString(7, menu.getCategory());
			pstmt.setInt(8, menu.getMenuId());

			pstmt.executeUpdate();

			System.out.println("Menu Updated Successfully");

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	@Override
	public void deleteMenu(int menuId) {
		String DELETE_QUERY = "DELETE FROM Menu WHERE menuId=?";

		Connection con = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);

			pstmt.setInt(1, menuId);

			int res = pstmt.executeUpdate();

			if (res > 0) {
				System.out.println("Menu Deleted Successfully");
			} else {
				System.out.println("Menu Not Found");
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<Menu> getAllMenuByRestaurant(int restaurantId) {

		String SELECT_QUERY = "SELECT * FROM Menu WHERE restaurantId = ?";

		Connection con = DBConnection.getConnection();

		List<Menu> menuList = new ArrayList<>();

		try {

			PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

			pstmt.setInt(1, restaurantId);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				Menu menu = new Menu();

				menu.setMenuId(rs.getInt("menuId"));
				menu.setRestaurantId(rs.getInt("restaurantId"));
				menu.setItemName(rs.getString("itemName"));
				menu.setDescription(rs.getString("description"));
				menu.setPrice(rs.getDouble("price"));
				menu.setCategory(rs.getString("category"));
				menu.setRating(rs.getFloat("rating"));
				menu.setImage(rs.getString("image"));

				menuList.add(menu);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return menuList;
	}

	@Override
	public List<Menu> getAllMenu() {

		String SELECT_QUERY = "SELECT * FROM Menu";

		Connection con = DBConnection.getConnection();

		List<Menu> menuList = new ArrayList<>();

		try {

			Statement stmt = con.createStatement();

			ResultSet rs = stmt.executeQuery(SELECT_QUERY);

			while (rs.next()) {

				Menu menu = new Menu();

				menu.setMenuId(rs.getInt("menuId"));
				menu.setRestaurantId(rs.getInt("restaurantId"));
				menu.setItemName(rs.getString("itemName"));
				menu.setDescription(rs.getString("description"));
				menu.setPrice(rs.getDouble("price"));
				menu.setRating(rs.getFloat("rating"));
				menu.setImage(rs.getString("image"));
				menu.setCategory(rs.getString("category"));

				menuList.add(menu);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return menuList;
	}

}
