package com.food.Model;

import java.util.HashMap;
import java.util.Map;

public class Cart {
	
	 // menuId -> CartItem
	 Map<Integer, CartItem> items;			//Integer = menuId, to fetch all information from Class CartItem
	
	public Cart() {
		 items = new HashMap<Integer, CartItem>();			//multiple cart item, so storing in hashMap for faster search Operation
	}

	public  void addItem(CartItem cartItem) {
			
		int menuId = cartItem.getMenuId();
		
		if(items.containsKey(menuId)) {
			
			CartItem existingCartItem = items.get(menuId);
			existingCartItem.setQuantity(existingCartItem.getQuantity() + cartItem.getQuantity()); // if item already present in Cart then Just increase the Quantity
		}
		else {
			
			items.put(menuId, cartItem); // adding new items 
		}
		
	}
	
	 // Return all cart items
    public Map<Integer, CartItem> getItems() {
        return items;
    }

	public void updateItem(int itemId, int quantity) {
				
		if(items.containsKey(itemId)) {
			
			if(quantity > 0) {
				CartItem existingItem = items.get(itemId);
				existingItem.setQuantity(quantity);
			} else {
				
				items.remove(itemId);
			}
		}
	}

	public void removeItem(Integer menuId) {
		
		items.remove(menuId);
		
	}

	
}
