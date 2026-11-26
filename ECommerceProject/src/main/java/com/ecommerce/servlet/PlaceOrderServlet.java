package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecommerce.util.DBConnection;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String name =
                    request.getParameter("name");

            String phone =
                    request.getParameter("phone");

            String address =
                    request.getParameter("address");

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement cartPs =
                    con.prepareStatement(
                    "SELECT * FROM cart");

            ResultSet rs =
                    cartPs.executeQuery();

            while(rs.next()) {

                String product =
                        rs.getString("product_name");

                double price =
                        rs.getDouble("price");

                int quantity =
                        rs.getInt("quantity");

                double total =
                        rs.getDouble("total");

                PreparedStatement orderPs =
                        con.prepareStatement(
                        "INSERT INTO orders(product_name,price,quantity,total,customer_name,phone,address) VALUES(?,?,?,?,?,?,?)");

                orderPs.setString(1, product);
                orderPs.setDouble(2, price);
                orderPs.setInt(3, quantity);
                orderPs.setDouble(4, total);
                orderPs.setString(5, name);
                orderPs.setString(6, phone);
                orderPs.setString(7, address);

                orderPs.executeUpdate();
            }

            PreparedStatement clearCart =
                    con.prepareStatement(
                    "DELETE FROM cart");

            clearCart.executeUpdate();

            response.sendRedirect(
                    "orderSuccess.jsp");

        } catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                    "Error : " + e.getMessage());
        }
    }
}