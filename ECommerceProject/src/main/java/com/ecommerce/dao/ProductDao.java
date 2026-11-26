package com.ecommerce.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.ecommerce.util.DBConnection;

public class ProductDao {

    // Show All Products
    public ResultSet getAllProducts() {

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM products";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            return ps.executeQuery();

        } catch(Exception e) {

            e.printStackTrace();
        }

        return null;
    }

    // Search Products
    public ResultSet searchProducts(String keyword) {

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM products WHERE product_name LIKE ?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1,
                    "%" + keyword + "%");

            return ps.executeQuery();

        } catch(Exception e) {

            e.printStackTrace();
        }

        return null;
    }
    public ResultSet getProductsByCategory(String category) {

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM products WHERE category=?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, category);

            return ps.executeQuery();

        } catch(Exception e) {

            e.printStackTrace();
        }

        return null;
    }
}