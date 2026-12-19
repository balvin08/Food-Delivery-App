package com.food.DAO;

import java.util.List;

import com.food.Model.Menu;

public interface MenuDAO {
		
	//Create
	void addMenu(Menu menu);
	
	//Read (Single Menu Item)
	Menu getMenu(int menuId);
	
	//Update
	void updateMenu(Menu menu);
	
	//delete
	void deleteMenu(int menuId);
	
	//// Read (All Menu Items of a Restaurant)
	List<Menu>getAllMenuByRestaurant(int restaurantId);
	
	// Read (All Menu Items)
	List<Menu>getAllMenu();
}
