package com.tap.model;

import java.sql.Timestamp;

public class OrderTable {
	private int OrderId;
	private int UserId;
	private int RestaurantId;
	private Timestamp OrderDate;
	private double TotalAmount;
	private String status;
	private String PaymentMethod;
	public OrderTable() {}
	public OrderTable(int userId, int restaurantId, Timestamp orderDate, double totalAmount, String status,
			String paymentMethod) {
		super();
		UserId = userId;
		RestaurantId = restaurantId;
		OrderDate = orderDate;
		TotalAmount = totalAmount;
		this.status = status;
		PaymentMethod = paymentMethod;
	}
	public OrderTable(int orderId, int userId, int restaurantId, Timestamp orderDate, double totalAmount, String status,
			String paymentMethod) {
		super();
		OrderId = orderId;
		UserId = userId;
		RestaurantId = restaurantId;
		OrderDate = orderDate;
		TotalAmount = totalAmount;
		this.status = status;
		PaymentMethod = paymentMethod;
	}
	public int getOrderId() {
		return OrderId;
	}
	public void setOrderId(int orderId) {
		OrderId = orderId;
	}
	public int getUserId() {
		return UserId;
	}
	public void setUserId(int userId) {
		UserId = userId;
	}
	public int getRestaurantId() {
		return RestaurantId;
	}
	public void setRestaurantId(int restaurantId) {
		RestaurantId = restaurantId;
	}
	public Timestamp getOrderDate() {
		return OrderDate;
	}
	public void setOrderDate(Timestamp orderDate) {
		OrderDate = orderDate;
	}
	public double getTotalAmount() {
		return TotalAmount;
	}
	public void setTotalAmount(double totalAmount) {
		TotalAmount = totalAmount;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getPaymentMethod() {
		return PaymentMethod;
	}
	public void setPaymentMethod(String paymentMethod) {
		PaymentMethod = paymentMethod;
	}
	@Override
	public String toString() {
		return "OrderTable [OrderId=" + OrderId + ", UserId=" + UserId + ", RestaurantId=" + RestaurantId
				+ ", OrderDate=" + OrderDate + ", TotalAmount=" + TotalAmount + ", status=" + status
				+ ", PaymentMethod=" + PaymentMethod + "]";
	}
	

}
