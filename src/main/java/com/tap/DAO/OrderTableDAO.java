package com.tap.DAO;

import java.util.List;

import com.tap.model.OrderTable;

public interface OrderTableDAO {
	int addOrderTable(OrderTable o);
	void updateOrderTable(OrderTable o);
	void deleteOrderTable(int id);
	OrderTable getOrderTable(int id);
	List<OrderTable>getAllOrderTable();
	List<OrderTable> getOrdersByUserId(int userId);
	void updateOrderStatus(int orderId, String status);
	int getTotalOrders();
	double getTotalRevenue();

}
