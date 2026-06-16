package com.gmailsecurity;

import java.sql.*;

public class UserDAO {

    // Register new user
    public static boolean registerUser(String name, String email, 
        String password, String dob, String profession, 
        String phone, String aesKey) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "INSERT INTO users (name, email, password, dob, profession, phone, aes_key) VALUES (?,?,?,?,?,?,?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, password);
        ps.setString(4, dob);
        ps.setString(5, profession);
        ps.setString(6, phone);
        ps.setString(7, aesKey);
        int result = ps.executeUpdate();
        conn.close();
        return result > 0;
    }

    // Login user
    public static ResultSet loginUser(String email, String password) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "SELECT * FROM users WHERE email=? AND password=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, email);
        ps.setString(2, password);
        return ps.executeQuery();
    }

    // Get user by email
    public static ResultSet getUserByEmail(String email) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "SELECT * FROM users WHERE email=?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, email);
        return ps.executeQuery();
    }

    // Get all users (for admin)
    public static ResultSet getAllUsers() throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "SELECT * FROM users";
        PreparedStatement ps = conn.prepareStatement(sql);
        return ps.executeQuery();
    }

    // Log user activity
    public static void logActivity(String email, String action, String ip) throws Exception {
        Connection conn = DBConnection.getConnection();
        String sql = "INSERT INTO activity_logs (user_email, action, ip_address) VALUES (?,?,?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, email);
        ps.setString(2, action);
        ps.setString(3, ip);
        ps.executeUpdate();
        conn.close();
    }
}