package com.ecommerce.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ecommerce.dao.UserDAO;
import com.ecommerce.model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Get Form Data

        String name =
                request.getParameter("name");

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        // Create User Object

        User user =
                new User(name, email, password);

        // Create DAO Object

        UserDAO dao =
                new UserDAO();

        // Register User

        boolean status =
                dao.registerUser(user);

        if(status) {

            // Redirect To Login Page

            response.sendRedirect("login.jsp");

        } else {

            // Registration Failed

            response.sendRedirect("register.jsp");
        }
    }
}