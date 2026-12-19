
package com.glowcart.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;
import java.io.FileInputStream;
import java.io.InputStream;

public class DBConnection {

    public static Connection getConnection() {

        try {
            Properties properties = new Properties();

            String configPath = System.getProperty("user.home")
                    + "/Downloads/vision/java1/GlowCart/db.properties";

            InputStream input = new FileInputStream(configPath);

            properties.load(input);
            input.close();

            String url = properties.getProperty("db.url");
            String user = properties.getProperty("db.username");
            String password = properties.getProperty("db.password");

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    url, user, password
            );

            System.out.println(
                    "GlowCart Database Connected Successfully!"
            );

            return con;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
