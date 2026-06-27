package com.tap.DAO;

import java.util.List;

import com.tap.model.OrderItem;

public interface OrderItemDAO {
	void addOrderItem(OrderItem i);
	void updateOrderItem(OrderItem i);
	void deleteOrderItem(int id);
	OrderItem getOrderItem(int id);
	List<OrderItem>getAllOrderItem();

}
