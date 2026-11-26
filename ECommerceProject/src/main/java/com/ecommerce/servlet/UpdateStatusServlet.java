package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.ecommerce.util.DBConnection;

@WebServlet("/updateStatus")
public class UpdateStatusServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
            Integer.parseInt(
            request.getParameter("id"));

            String status =
            request.getParameter("status");

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(
            "UPDATE orders SET status=? WHERE id=?");

            ps.setString(1, status);
            ps.setInt(2, id);

            ps.executeUpdate();

            response.sendRedirect(
            "manageOrders.jsp");

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}