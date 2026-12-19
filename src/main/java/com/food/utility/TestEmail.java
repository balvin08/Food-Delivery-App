package com.food.utility;

import java.util.Properties;
import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class TestEmail {

    private static final String SENDER_EMAIL = "balvinsingh0808@gmail.com";        // Your Gmail
    private static final String SENDER_PASSWORD = "ftdgqqavanqbijsb"; // Your 16-char App Password

    public static void main(String[] args) {
        System.out.println("Starting email test...");

        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        try {
            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
                }
            });

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(SENDER_EMAIL, "AURA Test"));
            message.setRecipient(Message.RecipientType.TO, new InternetAddress(SENDER_EMAIL));
            message.setSubject("AURA Mail System Test");
            message.setText("If you receive this, your Jakarta Mail SMTP setup is working 100%!");

            Transport.send(message);
            System.out.println("SUCCESS: Test email sent successfully!");

        } catch (Exception e) {
            System.err.println("FAILURE: Email test failed.");
            e.printStackTrace();
        }
    }
}