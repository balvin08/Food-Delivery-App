package com.food.DAO;

import java.util.List;

import com.food.Model.Restaurant;

public interface RestaurantDAO {

	void addRestaurant(Restaurant rest);

	Restaurant getRestaurant(int restId);

	void updateRestaurant(Restaurant rest);

	void deleteRestaurant(int restId);

	List<Restaurant> getAllRestaurant();

}
