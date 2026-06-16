package com.gmailsecurity;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class EmailSender {

    private static final String FROM_EMAIL = "kodisivadurgaprasad@gmail.com";
    private static final String APP_PASSWORD = "vircljoqjsymezio";

    public static void sendSecretKey(String toEmail, String userName, String secretKey) throws Exception {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
            }
        });

        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(FROM_EMAIL));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
        message.setSubject("Secret key");
        message.setText("Hello " + userName + ",\n\n" +
            "Your Secret Key for Security Mail Communicator is:\n\n" +
            secretKey + "\n\n" +
            "Please keep this key safe. You will need it to decrypt your emails.\n\n" +
            "Regards,\nSecurity Mail Communicator");

        Transport.send(message);
    }
}