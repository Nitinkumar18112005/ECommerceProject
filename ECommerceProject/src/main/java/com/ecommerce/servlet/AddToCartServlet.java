package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecommerce.util.DBConnection;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String product =
                    request.getParameter("product");

            double price =
                    Double.parseDouble(
                    request.getParameter("price"));

            Connection con =
                    DBConnection.getConnection();

            String sql =
            		"INSERT INTO cart(product_name,price,quantity,total) VALUES(?,?,?,?)";

            		PreparedStatement ps =
            		con.prepareStatement(sql);

            		ps.setString(1, product);
            		ps.setDouble(2, price);
            		ps.setInt(3, 1);
            		ps.setDouble(4, price);

            		ps.executeUpdate();

           response.sendRedirect("products.jsp?msg=added");

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}