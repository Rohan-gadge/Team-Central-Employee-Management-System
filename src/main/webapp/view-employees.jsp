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
    String searchKeyword = request.getParameter("search");
    List<Employee> employees;
    
    if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
        employees = employeeDAO.searchEmployees(searchKeyword);
    } else {
        employees = employeeDAO.getAllEmployees();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Employees - Employee Management System</title>
<link rel="stylesheet" href="css/style.css">

</head>
<body>
    <%-- ## CHANGE KIYA HAI: Header ko alag file se include kiya hai --%>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="card">
            <div class="card-header">
                <h3>All Employees (<%= employees.size() %>)</h3>
            </div>
            <div class="card-body">
                <!-- Success/Error Messages -->
                <% if (request.getParameter("success") != null) { %>
                    <div class="alert alert-success">
                        <%= request.getParameter("success").replace("+", " ") %>
                    </div>
                <% } else if (request.getParameter("error") != null) { %>
                    <div class="alert alert-danger">
                        Error: <%= request.getParameter("error").replace("+", " ") %>
                    </div>
                <% } %>
                
                <!-- Search and Actions -->
                <div class="search-box">
                    <form action="view-employees.jsp" method="get" style="display: flex; gap: 1rem; width: 100%;">
                        <input type="text" name="search" id="searchInput" placeholder="Search by name, email, or department..." 
                               value="<%= searchKeyword != null ? searchKeyword : "" %>" class="form-control">
                        <button type="submit" class="btn btn-primary">Search</button>
                        <% if (searchKeyword != null && !searchKeyword.isEmpty()) { %>
                            <a href="view-employees.jsp" class="btn btn-warning">Clear</a>
                        <% } %>
                    </form>
                    <a href="add-employee.jsp" class="btn btn-success">Add New</a>
                </div>
                
                <!-- Employees Table -->
                <% if (!employees.isEmpty()) { %>
                    <div class="table-responsive">
                        <table class="employee-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Phone</th>
                                    <th>Department</th>
                                    <th>Position</th>
                                    <th>Salary</th>
                                    <th>Joining Date</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Employee emp : employees) { %>
                                <tr>
                                    <td><%= emp.getId() %></td>
                                    <td><%= emp.getName() %></td>
                                    <td><%= emp.getEmail() %></td>
                                    <td><%= emp.getPhone() %></td>
                                    <td><%= emp.getDepartment() %></td>
                                    <td><%= emp.getPosition() %></td>
                                    <td>₹<%= String.format("%,.2f", emp.getSalary()) %></td>
                                    <td><%= emp.getJoiningDate() %></td>
                                    <td>
                                        <a href="edit-employee.jsp?id=<%= emp.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                                        <button onclick="confirmDelete(<%= emp.getId() %>, '<%= emp.getName() %>')" 
                                                class="btn btn-danger btn-sm">Delete</button>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div style="text-align: center; padding: 2rem; color: #666;">
                        <% if (searchKeyword != null && !searchKeyword.isEmpty()) { %>
                            <h3>No employees found for "<%= searchKeyword %>"</h3>
                            <p><a href="view-employees.jsp">View all employees</a></p>
                        <% } else { %>
                            <h3>No employees found</h3>
                            <p><a href="add-employee.jsp">Add your first employee</a></p>
                        <% } %>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>