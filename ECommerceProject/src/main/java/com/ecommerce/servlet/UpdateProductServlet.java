package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecommerce.util.DBConnection;

@WebServlet("/updateProduct")
public class UpdateProductServlet
extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,
            IOException {

        try {

            int id =
            Integer.parseInt(
            request.getParameter("id"));

            String productName =
            request.getParameter(
            "productName");

            double price =
            Double.parseDouble(
            request.getParameter(
            "price"));

            String imageUrl =
            request.getParameter(
            "imageUrl");

            String category =
            request.getParameter(
            "category");

            Connection con =
            DBConnection.getConnection();

            String sql =
            "UPDATE products SET product_name=?,price=?,image_url=?,category=? WHERE id=?";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,
            productName);

            ps.setDouble(2,
            price);

            ps.setString(3,
            imageUrl);

            ps.setString(4,
            category);

            ps.setInt(5,
            id);

            ps.executeUpdate();

            response.sendRedirect(
            "manageProducts.jsp");

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}