package com.ecommerce.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        if(username.equals("admin")
                && password.equals("admin123")) {

            HttpSession session =
                    request.getSession();

            session.setAttribute(
                    "admin", username);

            response.sendRedirect(
                    "admin.jsp");

        } else {

            response.sendRedirect(
                    "admin_login.jsp");
        }
    }
}