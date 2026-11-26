package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecommerce.util.DBConnection;

@WebServlet("/addProduct")
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String productName =
                    request.getParameter("productName");

            double price =
                    Double.parseDouble(
                    request.getParameter("price"));

            String imageUrl =
                    request.getParameter("imageUrl");

            String category =
                    request.getParameter("category");

            Connection con =
                    DBConnection.getConnection();

            String sql =
            "INSERT INTO products(product_name,price,image_url,category) VALUES(?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, productName);
            ps.setDouble(2, price);
            ps.setString(3, imageUrl);
            ps.setString(4, category);

            ps.executeUpdate();

            response.sendRedirect("admin.jsp");

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}