package com.food.Model;

public class Restaurant {

	private int restaurantId;
	private String resName;
	private String cuisineType;
	private int deliveryTime;
	private String address;
	private float rating;
	private String image;
	

	public Restaurant() {

	}

	

	public Restaurant(int restaurantId, String resName, String cuisineType, int deliveryTime, String address,
			float rating, String image) {
		super();
		this.restaurantId = restaurantId;
		this.resName = resName;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.image = image;
	}



	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getResName() {
		return resName;
	}

	public void setResName(String resName) {
		this.resName = resName;
	}

	public String getCuisineType() {
		return cuisineType;
	}

	public void setCuisineType(String cuisineType) {
		this.cuisineType = cuisineType;
	}

	public int getDeliveryTime() {
		return deliveryTime;
	}

	public void setDeliveryTime(int deliveryTime) {
		this.deliveryTime = deliveryTime;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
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

	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", resName=" + resName + ", cuisineType=" + cuisineType
				+ ", deliveryTime=" + deliveryTime + ", address=" + address + ", rating=" + rating + ", image=" + image
				+ "]";
	}

	

}
