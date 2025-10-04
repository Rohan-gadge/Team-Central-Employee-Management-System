package com.employee.servlet;

import java.io.IOException;
import java.sql.Date;

// ## CHANGE: 'jakarta' ko 'javax' se badla gaya hai ##
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.employee.dao.EmployeeDAO;
import com.employee.model.Employee;

@WebServlet("/add-employee")
public class AddEmployeeServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO;

    @Override
    public void init() {
        employeeDAO = new EmployeeDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String department = request.getParameter("department");
            String position = request.getParameter("position");
            double salary = Double.parseDouble(request.getParameter("salary"));
            Date joiningDate = Date.valueOf(request.getParameter("joiningDate"));
            
            Employee employee = new Employee(name, email, phone, department, position, salary, joiningDate);
            
            if (employeeDAO.addEmployee(employee)) {
                request.setAttribute("successMessage", "Employee added successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to add employee!");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }
        
        request.getRequestDispatcher("add-employee.jsp").forward(request, response);
    }
}