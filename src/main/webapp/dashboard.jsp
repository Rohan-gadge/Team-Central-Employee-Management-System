<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>
<%
    // Check if user is logged in
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    EmployeeDAO employeeDAO = new EmployeeDAO();
    List<Employee> employees = employeeDAO.getAllEmployees();
    int totalEmployees = employees.size();
    
    // ## CHANGE KIYA HAI ##
    // Department count ko hardcoded 5 se dynamic kiya hai
    int departmentCount = employeeDAO.getDepartmentCount();
    
    // Calculate total salary
    double totalSalary = 0;
    for (Employee emp : employees) {
        totalSalary += emp.getSalary();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Employee Management System</title>
<link rel="stylesheet" href="css/style.css">

</head>
<body>
    
    <%-- ## CHANGE KIYA HAI: Header ko alag file se include kiya hai --%>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <h2>Welcome to Employee Management System</h2>
        
        <!-- Statistics Cards -->
        <div class="stats-grid">
            <div class="stat-card employees">
                <h3><%= totalEmployees %></h3>
                <p>Total Employees</p>
            </div>
            <div class="stat-card departments">
                <%-- ## CHANGE KIYA HAI: Department count ab dynamic hai --%>
                <h3><%= departmentCount %></h3>
                <p>Departments</p>
            </div>
            <div class="stat-card salary">
                <h3>₹<%= String.format("%,.0f", totalSalary) %></h3>
                <p>Total Salary</p>
            </div>
        </div>
        
        <!-- Quick Actions -->
        <div class="card">
            <div class="card-header">
                <h3>Quick Actions</h3>
            </div>
            <div class="card-body">
                <div class="quick-actions">
                    <a href="add-employee.jsp" class="btn btn-success">
                        Add New Employee
                    </a>
                    <a href="view-employees.jsp" class="btn btn-primary">
                        View All Employees
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Recent Employees -->
        <div class="card">
            <div class="card-header">
                <h3>Recent Employees</h3>
            </div>
            <div class="card-body">
                <% if (!employees.isEmpty()) { %>
                    <div class="table-responsive">
                        <table class="employee-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Department</th>
                                    <th>Salary</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    // Sirf 5 recent employees dikhayega
                                    for (int i = 0; i < Math.min(employees.size(), 5); i++) {
                                        Employee emp = employees.get(i);
                                %>
                                <tr>
                                    <td><%= emp.getId() %></td>
                                    <td><%= emp.getName() %></td>
                                    <td><%= emp.getEmail() %></td>
                                    <td><%= emp.getDepartment() %></td>
                                    <td>₹<%= String.format("%,.2f", emp.getSalary()) %></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <p>No employees found. <a href="add-employee.jsp">Add your first employee</a>.</p>
                <% } %>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>
