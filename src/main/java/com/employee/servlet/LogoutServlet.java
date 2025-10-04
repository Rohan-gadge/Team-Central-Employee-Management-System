package com.employee.servlet;

import java.io.IOException;

// ## CHANGE: 'jakarta' ko 'javax' se badla gaya hai ##
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout") // URL pattern ko /logout kiya
public class LogoutServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false); // Naya session na banaye
        if (session != null) {
            session.invalidate(); // Session ko khatm kare
        }
        
        // Login page par wapas bhej de
        response.sendRedirect("login.jsp");
    }
}