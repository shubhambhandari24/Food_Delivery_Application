package com.tap.model;

import java.sql.Timestamp;

public class Menu {
	private int menuId;
	private int RestaurantId;
	private String itemName;
	private double price;
	private boolean isAvailable;
	private String Category;
	private Timestamp CreatedAt;
	private Timestamp UpdatedAt;
	private Timestamp DeletedAt;
	private String imagepath; 

	public Menu() {}
	

	
	public Menu(int menuId, int restaurantId, String itemName, double price, boolean isAvailable, String category,
			String imagepath) {
		super();
		this.menuId = menuId;
		RestaurantId = restaurantId;
		this.itemName = itemName;
		this.price = price;
		this.isAvailable = isAvailable;
		Category = category;
		this.imagepath = imagepath;
	}



	public Menu(String itemName, double price, boolean isAvailable, String category, String imagepath) {
		super();
		this.itemName = itemName;
		this.price = price;
		this.isAvailable = isAvailable;
		Category = category;
		this.imagepath = imagepath;
	}



	public Menu(int restaurantId, String itemName, double price, boolean isAvailable, String category) {
		RestaurantId = restaurantId;
		this.itemName = itemName;
		this.price = price;
		this.isAvailable = isAvailable;
		Category = category;
	}

	public Menu(int restaurantId, String itemName, double price, boolean isAvailable, String category, String imagepath) {
		RestaurantId = restaurantId;
		this.itemName = itemName;
		this.price = price;
		this.isAvailable = isAvailable;
		Category = category;
		this.imagepath = imagepath;
	}


	public Menu(int menuId, int restaurantId, String itemName, double price, boolean isAvailable, String category,
			Timestamp updatedAt, Timestamp deletedAt) {
		super();
		this.menuId = menuId;
		RestaurantId = restaurantId;
		this.itemName = itemName;
		this.price = price;
		this.isAvailable = isAvailable;
		Category = category;
		UpdatedAt = updatedAt;
		DeletedAt = deletedAt;
	}


	public Menu(int menuId, int restaurantId, String itemName, double price, boolean isAvailable, String category,
			Timestamp updatedAt, Timestamp deletedAt, String imagepath) {
		super();
		this.menuId = menuId;
		RestaurantId = restaurantId;
		this.itemName = itemName;
		this.price = price;
		this.isAvailable = isAvailable;
		Category = category;
		UpdatedAt = updatedAt;
		DeletedAt = deletedAt;
		this.imagepath = imagepath;
	}

	// Constructor without menuId (backward compat)
	public Menu(int restaurantId, String itemName, double price, boolean isAvailable, String category,
			Timestamp updatedAt, Timestamp deletedAt) {
		super();
		RestaurantId = restaurantId;
		this.itemName = itemName;
		this.price = price;
		this.isAvailable = isAvailable;
		Category = category;
		UpdatedAt = updatedAt;
		DeletedAt = deletedAt;
	}

	public int getMenuId() {
		return menuId;
	}
	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}
	public int getRestaurantId() {
		return RestaurantId;
	}
	public void setRestaurantId(int restaurantId) {
		RestaurantId = restaurantId;
	}
	public String getItemName() {
		return itemName;
	}
	public void setItemName(String itemName) {
		this.itemName = itemName;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	public boolean getIsAvailable() {
		return isAvailable;
	}
	public void setIsAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}
	public String getCategory() {
		return Category;
	}
	public void setCategory(String category) {
		Category = category;
	}
	public Timestamp getCreatedAt() {
		return CreatedAt;
	}
	public void setCreatedAt(Timestamp createdAt) {
		CreatedAt = createdAt;
	}
	public Timestamp getUpdatedAt() {
		return UpdatedAt;
	}
	public void setUpdatedAt(Timestamp updatedAt) {
		UpdatedAt = updatedAt;
	}
	public Timestamp getDeletedAt() {
		return DeletedAt;
	}
	public void setDeletedAt(Timestamp deletedAt) {
		DeletedAt = deletedAt;
	}


	public String getImagepath() {
		return imagepath;
	}
	public void setImagepath(String imagepath) {
		this.imagepath = imagepath;
	}

	@Override
	public String toString() {
		return "Menu [menuId=" + menuId + ", RestaurantId=" + RestaurantId + ", itemName=" + itemName + ", price="
				+ price + ", isAvailable=" + isAvailable + ", Category=" + Category + ", CreatedAt=" + CreatedAt
				+ ", UpdatedAt=" + UpdatedAt + ", DeletedAt=" + DeletedAt + ", imagepath=" + imagepath + "]";
	}
}
