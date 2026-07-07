package com.tap.Servlet;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.util.List;
public class N8nWebhookService {
    private static final String N8N_WEBHOOK_URL = "http://localhost:5678/webhook/order-confirmed";
    public static void sendOrderConfirmation(
            String customerName,
            String customerEmail,
            String restaurantName,
            int orderId,
            double totalAmount,
            String paymentMethod,
            List<String> orderItems) {
        new Thread(() -> {
            try {
                URL url = URI.create(N8N_WEBHOOK_URL).toURL();
                HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("POST");
                conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
                conn.setDoOutput(true);
                conn.setConnectTimeout(5000);
                conn.setReadTimeout(5000);
                StringBuilder json = new StringBuilder();
                json.append("{");
                json.append("\"customerName\":\"").append(escapeJson(customerName)).append("\",");
                json.append("\"customerEmail\":\"").append(escapeJson(customerEmail)).append("\",");
                json.append("\"restaurantName\":\"").append(escapeJson(restaurantName)).append("\",");
                json.append("\"orderId\":").append(orderId).append(",");
                json.append("\"totalAmount\":").append(totalAmount).append(",");
                json.append("\"paymentMethod\":\"").append(escapeJson(paymentMethod)).append("\",");
                json.append("\"orderItems\":[");

                for (int i = 0; i < orderItems.size(); i++) {
                    json.append(orderItems.get(i));
                    if (i < orderItems.size() - 1) {
                        json.append(",");
                    }
                }

                json.append("]");
                json.append("}");

                // Send the request
                try (OutputStream os = conn.getOutputStream()) {
                    byte[] input = json.toString().getBytes("UTF-8");
                    os.write(input, 0, input.length);
                }

                int responseCode = conn.getResponseCode();
                System.out.println("[n8n Webhook] Response Code: " + responseCode);

                conn.disconnect();

            } catch (Exception e) {
                // Log the error but don't break the checkout flow
                System.err.println("[n8n Webhook] Failed to send order confirmation: " + e.getMessage());
                e.printStackTrace();
            }
        }).start();
    }
    private static String escapeJson(String value) {
        if (value == null) return "";
        return value
                .replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }
}
