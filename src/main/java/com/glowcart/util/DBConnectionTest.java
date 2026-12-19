package com.glowcart.util;

import java.sql.Connection;

public class DBConnectionTest {

    public static void main(String[] args) {

        System.out.println("Testing GlowCart Database...");

        Connection con = DBConnection.getConnection();

        if (con != null) {

            System.out.println("Connection Test Successful!");

            try {
                con.close();
                System.out.println("Database Connection Closed.");

            } catch (Exception e) {
                e.printStackTrace();
            }

        } else {

            System.out.println("Connection Failed!");
        }
    }
}