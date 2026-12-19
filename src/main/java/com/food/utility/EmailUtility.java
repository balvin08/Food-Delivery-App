package com.food.utility;

import java.util.Properties;
import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

import com.food.Model.Order;
import com.food.Model.OrderItem;

public class EmailUtility {

    // --- SENDER CONFIGURATION ---
	private static final String SENDER_EMAIL = "balvinsingh0808@gmail.com";        // Your Gmail
    private static final String SENDER_PASSWORD = "ftdgqqavanqbijsb"; // Your 16-char App Password
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";

    /**
     * Sends a rich HTML receipt asynchronously in a separate Thread.
     */
    public static void sendOrderConfirmationEmailAsync(final String recipientEmail, final String recipientName, final Order order) {
        new Thread(() -> {
            try {
                // 1. SMTP Server Properties
                Properties props = new Properties();
                props.put("mail.smtp.auth", "true");
                props.put("mail.smtp.starttls.enable", "true");
                props.put("mail.smtp.host", SMTP_HOST);
                props.put("mail.smtp.port", SMTP_PORT);

                // 2. Create Mail Session with Authentication
                Session session = Session.getInstance(props, new Authenticator() {
                    @Override
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
                    }
                });

                // 3. Build MimeMessage
                Message message = new MimeMessage(session);
                message.setFrom(new InternetAddress(SENDER_EMAIL, "AURA Culinary"));
                message.setRecipient(Message.RecipientType.TO, new InternetAddress(recipientEmail));
                message.setSubject("Order Confirmed! #AURA-" + order.getOrderId());

                // 4. Build HTML Body Content
                String htmlContent = buildHtmlEmailContent(recipientName, order);
                message.setContent(htmlContent, "text/html; charset=utf-8");

                // 5. Send Email
                Transport.send(message);
                System.out.println("Email receipt sent successfully to " + recipientEmail);

            } catch (Exception e) {
                System.err.println("Failed to send order confirmation email: " + e.getMessage());
                e.printStackTrace();
            }
        }).start(); // Runs in background thread without blocking servlet execution
    }

    /**
     * Builds a styled HTML table receipt matching AURA's design.
     */
    private static String buildHtmlEmailContent(String recipientName, Order order) {
        StringBuilder itemsTableRows = new StringBuilder();

        if (order.getOrderItems() != null) {
            for (OrderItem item : order.getOrderItems()) {
                itemsTableRows.append("<tr>")
                    .append("<td style='padding: 12px 0; border-bottom: 1px solid #222; color: #FFFFFF;'>")
                    .append("<span style='color: #E2B155; font-weight: bold;'>").append(item.getQuantity()).append("x</span> ")
                    .append(item.getItemName())
                    .append("</td>")
                    .append("<td style='padding: 12px 0; border-bottom: 1px solid #222; color: #CCCCCC; text-align: right;'>₹")
                    .append(item.getTotalPrice())
                    .append("</td>")
                    .append("</tr>");
            }
        }

        return "<!DOCTYPE html>"
            + "<html>"
            + "<body style='background-color: #050508; color: #FFFFFF; font-family: Arial, sans-serif; margin: 0; padding: 40px 20px;'>"
            + "<div style='max-width: 600px; margin: 0 auto; background: #0A0A10; border: 1px solid #222; border-radius: 20px; padding: 32px;'>"
            + "<div style='text-align: center; margin-bottom: 24px;'>"
            + "<h1 style='color: #E2B155; font-size: 28px; margin: 0;'>AURA</h1>"
            + "<p style='color: #888888; font-size: 14px; margin-top: 4px;'>Culinary Order Confirmation</p>"
            + "</div>"
            + "<div style='background: rgba(36, 150, 63, 0.15); border: 1px solid #24963f; border-radius: 12px; padding: 16px; text-align: center; margin-bottom: 24px;'>"
            + "<h3 style='color: #3CD070; margin: 0;'>Order Placed Successfully!</h3>"
            + "<p style='color: #CCCCCC; font-size: 13px; margin: 4px 0 0 0;'>Order ID: #AURA-" + order.getOrderId() + "</p>"
            + "</div>"
            + "<p style='font-size: 15px; color: #DDDDDD;'>Hi <strong>" + recipientName + "</strong>,</p>"
            + "<p style='font-size: 14px; color: #AAAAAA; line-height: 1.5;'>Thank you for your order. We are preparing your meal in a temperature-controlled vault.</p>"
            + "<h4 style='color: #E2B155; border-bottom: 1px solid #333; padding-bottom: 8px; margin-top: 28px;'>Order Summary</h4>"
            + "<table style='width: 100%; border-collapse: collapse; font-size: 14px;'>"
            + itemsTableRows.toString()
            + "</table>"
            + "<div style='margin-top: 20px; padding-top: 12px; border-top: 1px dashed #444;'>"
            + "<div style='display: flex; justify-content: space-between; margin-bottom: 8px; color: #888888; font-size: 13px;'><span>Payment Mode:</span> <strong style='color: #FFF;'>" + order.getPaymentMode() + "</strong></div>"
            + "<div style='display: flex; justify-content: space-between; margin-bottom: 8px; color: #888888; font-size: 13px;'><span>Delivery Address:</span> <strong style='color: #FFF;'>" + order.getDeliveryAddress() + "</strong></div>"
            + "<div style='display: flex; justify-content: space-between; margin-top: 16px; font-size: 18px; font-weight: bold; color: #E2B155;'><span>Grand Total:</span> <span>₹" + order.getTotalAmount() + "</span></div>"
            + "</div>"
            + "<div style='text-align: center; margin-top: 36px; padding-top: 20px; border-top: 1px solid #222; color: #666666; font-size: 12px;'>"
            + "<p>AURA Dining Experience &copy; 2026. All rights reserved.</p>"
            + "</div>"
            + "</div>"
            + "</body>"
            + "</html>";
    }
}