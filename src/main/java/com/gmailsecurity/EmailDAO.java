package com.gmailsecurity;

import java.sql.*;

public class EmailDAO {

    // Send encrypted email
    public static boolean sendEmail(String senderEmail, String receiverEmail,
        String subject, String message, String encryptedMessage) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "INSERT INTO emails (sender_email, receiver_email, subject, message, encrypted_message) VALUES (?,?,?,?,?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, senderEmail);
        ps.setString(2, receiverEmail);
        ps.setString(3, subject);
        ps.setString(4, message);
        ps.setString(5, encryptedMessage);
        int result = ps.executeUpdate();
        conn.close();
        return result > 0;
    }

    // Get inbox emails for a user
    public static ResultSet getInbox(String receiverEmail) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "SELECT * FROM emails WHERE receiver_email=? ORDER BY sent_at DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, receiverEmail);
        return ps.executeQuery();
    }

    // Get sent emails for a user
    public static ResultSet getSentEmails(String senderEmail) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "SELECT * FROM emails WHERE sender_email=? ORDER BY sent_at DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, senderEmail);
        return ps.executeQuery();
    }

    // Get single email by ID
    public static ResultSet getEmailById(int id) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "SELECT * FROM emails WHERE id=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, id);
        return ps.executeQuery();
    }

    // Get all emails (for admin)
    public static ResultSet getAllEmails() throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "SELECT * FROM emails ORDER BY sent_at DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        return ps.executeQuery();
    }
}