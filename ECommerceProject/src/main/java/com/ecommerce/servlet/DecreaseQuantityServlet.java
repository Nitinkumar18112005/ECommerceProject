package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecommerce.util.DBConnection;

@WebServlet("/decreaseQty")
public class DecreaseQuantityServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
            Integer.parseInt(
            request.getParameter("id"));

            Connection con =
            DBConnection.getConnection();

            String sql =
            "UPDATE cart SET quantity=quantity-1,total=price*(quantity-1) WHERE id=? AND quantity>1";

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

            response.sendRedirect("cart.jsp");

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}