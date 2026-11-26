package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecommerce.util.DBConnection;

@WebServlet("/deleteProduct")
public class DeleteProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
            Integer.parseInt(
            request.getParameter("id"));

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(
            "DELETE FROM products WHERE id=?");

            ps.setInt(1, id);

            ps.executeUpdate();

            response.sendRedirect(
            "manageProducts.jsp");

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}