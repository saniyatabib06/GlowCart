
package com.glowcart.dao;

import com.glowcart.model.Customer;
import com.glowcart.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerDAO {

    public boolean registerCustomer(Customer customer) {

        String sql = "INSERT INTO customers "
                + "(name, email, password, address) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, customer.getName());
            ps.setString(2, customer.getEmail().trim());
            ps.setString(3, customer.getPassword());
            ps.setString(4, customer.getAddress());

            int result = ps.executeUpdate();

            return result > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public Customer loginCustomer(String email, String password) {

        String sql = "SELECT * FROM customers WHERE email = ? AND password = ?";

        if (email == null || password == null) {
            return null;
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email.trim());
            ps.setString(2, password);

            System.out.println("Login email received: " + email.trim());
            System.out.println("Password received: " + (password != null));

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Customer customer = new Customer();

                    customer.setCustomerId(rs.getInt("customer_id"));
                    customer.setName(rs.getString("name"));
                    customer.setEmail(rs.getString("email"));
                    customer.setPassword(rs.getString("password"));
                    customer.setAddress(rs.getString("address"));

                    return customer;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}
