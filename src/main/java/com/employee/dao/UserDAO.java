
package com.employee.dao;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    private String hashPassword(String password) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] encodedhash = digest.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder(2 * encodedhash.length);
            for (byte b : encodedhash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (Exception e) {
            throw new RuntimeException("Error hashing password", e);
        }
    }

    public boolean validateUser(String username, String password) {
        String sql = "SELECT password FROM admin_users WHERE username = ?";
        
        // ## DEBUGGING CODE START ##
        System.out.println("--- Starting Validation Process ---");
        System.out.println("Username entered: " + username);
        System.out.println("Password entered: " + password);
        // ## DEBUGGING CODE END ##

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String storedHash = rs.getString("password").trim(); // .trim() add kiya hai extra space hatane ke liye
                String enteredHash = hashPassword(password);
                
                // ## DEBUGGING CODE START ##
                System.out.println("Hash from Database: " + storedHash);
                System.out.println("Hash from User Input: " + enteredHash);
                
                boolean areTheyEqual = storedHash.equals(enteredHash);
                System.out.println("Do they match? : " + areTheyEqual);
                System.out.println("--- Validation Process Finished ---");
                // ## DEBUGGING CODE END ##
                
                return areTheyEqual;
            } else {
                // ## DEBUGGING CODE START ##
                System.out.println("User '" + username + "' not found in database.");
                System.out.println("--- Validation Process Finished ---");
                // ## DEBUGGING CODE END ##
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
}