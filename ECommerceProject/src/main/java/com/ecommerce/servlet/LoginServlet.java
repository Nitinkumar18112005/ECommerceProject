package com.ecommerce.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        if(email.equals("admin@gmail.com")
                && password.equals("admin123")) {

            HttpSession session =
                    request.getSession();

            session.setAttribute("user", email);
            session.setAttribute("userEmail",email);

            response.sendRedirect("products.jsp");

        } else {

            response.sendRedirect("login.jsp");
        }
    }
}