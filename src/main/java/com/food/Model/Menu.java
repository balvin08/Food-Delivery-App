package com.food.Model;

public class Menu {
	 	private int menuId;
	    private int restaurantId;		//forigen Key from restuarant database
	    private String itemName;
	    private String description;
	    private double price;
	    private float rating;
	    private String image;
	    private String category;
	    
	    public Menu() {
			// TODO Auto-generated constructor stub
		}
	    
		public Menu(int menuId, int restaurantId, String itemName, String description, double price, float rating,
				String image, String category) {
			super();
			this.menuId = menuId;
			this.restaurantId = restaurantId;
			this.itemName = itemName;
			this.description = description;
			this.price = price;
			this.rating = rating;
			this.image = image;
			this.category = category;
		}

		

		public int getMenuId() {
			return menuId;
		}

		public void setMenuId(int menuId) {
			this.menuId = menuId;
		}

		public int getRestaurantId() {
			return restaurantId;
		}

		public void setRestaurantId(int restaurantId) {
			this.restaurantId = restaurantId;
		}

		public String getItemName() {
			return itemName;
		}

		public void setItemName(String itemName) {
			this.itemName = itemName;
		}

		public String getDescription() {
			return description;
		}

		public void setDescription(String description) {
			this.description = description;
		}

		public double getPrice() {
			return price;
		}

		public void setPrice(double price) {
			this.price = price;
		}

		public float getRating() {
			return rating;
		}

		public void setRating(float rating) {
			this.rating = rating;
		}

		public String getImage() {
			return image;
		}

		public void setImage(String image) {
			this.image = image;
		}
		public String getCategory() {
			return category;
		}

		public void setCategory(String category) {
			this.category = category;
		}

		@Override
		public String toString() {
			return "Menu [menuId=" + menuId + ", restaurantId=" + restaurantId + ", itemName=" + itemName
					+ ", description=" + description + ", price=" + price + ", rating=" + rating + ", image=" + image
					+ ", category=" + category + "]";
		}

		
	
	
}
