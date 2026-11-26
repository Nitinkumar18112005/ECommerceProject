
package com.ecommerce.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ecommerce.util.DBConnection;

@WebServlet("/removeCart")
public class RemoveFromCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(
                    request.getParameter("id"));

            Connection con =
                    DBConnection.getConnection();

            if(con == null) {

                response.getWriter().println(
                        "Database Connection Failed");

                return;
            }

            PreparedStatement ps =
                    con.prepareStatement(
                    "DELETE FROM cart WHERE id=?");

            ps.setInt(1, id);

            ps.executeUpdate();

            response.sendRedirect("cart.jsp");

        } catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                    "Error : " + e.getMessage());
        }
    }
}
