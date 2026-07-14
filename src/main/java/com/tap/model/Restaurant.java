package com.tap.model;

public class Restaurant {
	private int RestaurantId;
	private String name;
	private String Culsinetype;
	private int deliveryTime;
	private String address;
	private double rating;
	private boolean isActive;
	private String imagepath;
	
	public Restaurant() {}
	
	public Restaurant(String name, String culsinetype, int deliveryTime, String address,
			double rating, boolean isActive) {
		super();
		this.name = name;
		Culsinetype = culsinetype;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
	}
	public Restaurant(String name, String culsinetype, int deliveryTime, String address,
			double rating, boolean isActive, String imagepath) {
		super();
		this.name = name;
		Culsinetype = culsinetype;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
		this.imagepath = imagepath;
	}

	public Restaurant(int restaurantId, String name, String culsinetype, int deliveryTime, String address,
			double rating, boolean isActive) {
		super();
		RestaurantId = restaurantId;
		this.name = name;
		Culsinetype = culsinetype;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
	}
	public Restaurant(int restaurantId, String name, String culsinetype, int deliveryTime, String address,
			double rating, boolean isActive, String imagepath) {
		super();
		RestaurantId = restaurantId;
		this.name = name;
		Culsinetype = culsinetype;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
		this.imagepath = imagepath;
	}

	@Override
	public String toString() {
		return "Restaurant [RestaurantId=" + RestaurantId + ", name=" + name + ", Culsinetype=" + Culsinetype
				+ ", deliveryTime=" + deliveryTime + ", address=" + address + ", rating=" + rating + ", isActive="
				+ isActive + ", imagepath=" + imagepath + "]";
	}

	public int getRestaurantId() {
		return RestaurantId;
	}
	public void setRestaurantId(int restaurantId) {
		RestaurantId = restaurantId;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getCulsinetype() {
		return Culsinetype;
	}
	public void setCulsinetype(String culsinetype) {
		Culsinetype = culsinetype;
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
	public double getRating() {
		return rating;
	}
	public void setRating(double rating) {
		this.rating = rating;
	}
	public boolean isActive() {
		return isActive;
	}
	public void setActive(boolean isActive) {
		this.isActive = isActive;
	}
	public String getImagepath() {
		return imagepath;
	}
	public void setImagepath(String imagepath) {
		this.imagepath = imagepath;
	}
}
