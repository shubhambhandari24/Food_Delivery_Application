package com.tap.model;

public class OrderItem {
	private int orderitemId;
	private int orderId;
	private int menuId;
	private int Quantity;
	private double itemTotal;
	public OrderItem() {}
	public OrderItem(int orderitemId, int orderId, int menuId, int quantity, double itemTotal) {
		super();
		this.orderitemId = orderitemId;
		this.orderId = orderId;
		this.menuId = menuId;
		Quantity = quantity;
		this.itemTotal = itemTotal;
	}
	public OrderItem(int orderId, int menuId, int quantity, double itemTotal) {
		super();
		this.orderId = orderId;
		this.menuId = menuId;
		Quantity = quantity;
		this.itemTotal = itemTotal;
	}
	public int getOrderitemId() {
		return orderitemId;
	}
	public void setOrderitemId(int orderitemId) {
		this.orderitemId = orderitemId;
	}
	public int getOrderId() {
		return orderId;
	}
	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}
	public int getMenuId() {
		return menuId;
	}
	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}
	public int getQuantity() {
		return Quantity;
	}
	public void setQuantity(int quantity) {
		Quantity = quantity;
	}
	public double getItemTotal() {
		return itemTotal;
	}
	public void setItemTotal(double itemTotal) {
		this.itemTotal = itemTotal;
	}
	@Override
	public String toString() {
		return "OrderItem [orderitemId=" + orderitemId + ", orderId=" + orderId + ", menuId=" + menuId + ", Quantity="
				+ Quantity + ", itemTotal=" + itemTotal + "]";
	}
	

}
