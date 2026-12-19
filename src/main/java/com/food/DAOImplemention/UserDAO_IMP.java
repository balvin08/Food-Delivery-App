package com.food.DAOImplemention;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.UserDAO;
import com.food.Model.User;
import com.food.utility.DBConnection;

public class UserDAO_IMP implements UserDAO {

	public void addUser(User user) {
		String Insert_Query = "INSERT INTO `user`( `userName`, `password`, `email`, `address`, `role`, `createdDate`,"
				+ " `lastLoginDate`) Values (?,?,?,?,?,?,?)";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(Insert_Query);
			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmail());
			pstmt.setString(4, user.getAddress());
			pstmt.setString(5, user.getRole());
			pstmt.setTimestamp(6, user.getCreatedDate());
			pstmt.setTimestamp(7, user.getLastLoginDate());

			int res = pstmt.executeUpdate();
			if (res > 0) {
				System.out.println("Row is inserted successful");
			} else {
				System.out.println("Row is not Inserted");
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	public User getUser(int userId) {
		String Select_Query = "SELECT * FROM user WHERE userId = ?";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(Select_Query);) {

			pstmt.setInt(1, userId);

			ResultSet rs = pstmt.executeQuery();
			if (rs.next()) {

				User user = new User();

				user.setUserId(rs.getInt("userId"));
				user.setUserName(rs.getString("userName"));
				user.setPassword(rs.getString("password"));
				user.setEmail(rs.getString("email"));
				user.setAddress(rs.getString("address"));
				user.setRole(rs.getString("role"));
				user.setCreatedDate(rs.getTimestamp("createdDate"));
				user.setLastLoginDate(rs.getTimestamp("lastLoginDate"));

				return user;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	public void updateUser(User user) {

		String UPDATE_QUERY = "UPDATE user SET userName = ? , password = ?, email = ?, address = ?, lastLoginDate = ? WHERE userId = ?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmail());
			pstmt.setString(4, user.getAddress());
			pstmt.setTimestamp(5, user.getLastLoginDate());

			pstmt.setInt(6, user.getUserId());

			pstmt.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	public void deletUser(int userId) {
		String DELETE_QUERY = " DELETE FROM user WHERE userId = ?";

		Connection con = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);

			pstmt.setInt(1, userId);

			pstmt.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	public List<User> getAllUser() {

		String SELECT_QUERY = " SELECT * FROM user";

		Connection con = DBConnection.getConnection();

		List<User> userList = new ArrayList<User>();

		try {
			Statement stmt = con.createStatement();

			ResultSet res = stmt.executeQuery(SELECT_QUERY);

			while (res.next()) {

				User user = new User();

				user.setUserId(res.getInt("userId"));
				user.setUserName(res.getString("userName"));
				user.setPassword(res.getString("password"));
				user.setEmail(res.getString("email"));
				user.setAddress(res.getString("address"));
				user.setRole(res.getString("role"));
				user.setCreatedDate(res.getTimestamp("createdDate"));
				user.setLastLoginDate(res.getTimestamp("lastLoginDate"));

				userList.add(user);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return userList;
	}

}

//This is Pacakage Where we Write the Logic for the Every class example(user, getUSer,updateUser...)