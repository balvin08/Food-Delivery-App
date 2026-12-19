package com.food.DAO;

import java.util.List;

import com.food.Model.User;

public interface UserDAO {
	
	void addUser(User user);
	
	User getUser(int userId);
	
	void updateUser(User user);
	
	void deletUser(int userId);
	
	List<User>getAllUser();
}

 


//It will contain only method declarations(which is giving by Manager your task is to create new 
// pacakage and implement this interface and give body)