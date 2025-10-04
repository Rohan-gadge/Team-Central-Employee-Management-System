package com.employee.servlet;

import java.io.IOException;

// ## CHANGE: 'jakarta' ko 'javax' se badla gaya hai ##
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.employee.dao.EmployeeDAO;

@WebServlet("/delete-employee")
public class DeleteEmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO;

    @Override
    public void init() {
        employeeDAO = new EmployeeDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            if (employeeDAO.deleteEmployee(id)) {
                response.sendRedirect("view-employees.jsp?success=Employee+deleted+successfully");
            } else {
                response.sendRedirect("view-employees.jsp?error=Failed+to+delete+employee");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view-employees.jsp?error=An+error+occurred");
        }
    }
}