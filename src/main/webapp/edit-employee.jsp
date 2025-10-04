
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.employee.dao.EmployeeDAO" %>
<%@ page import="com.employee.model.Employee" %>
<%
    // Check if user is logged in
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int employeeId = 0;
    Employee employee = null;
    
    try {
        employeeId = Integer.parseInt(request.getParameter("id"));
        EmployeeDAO employeeDAO = new EmployeeDAO();
        employee = employeeDAO.getEmployeeById(employeeId);
        
        if (employee == null) {
            response.sendRedirect("view-employees.jsp?error=employee_not_found");
            return;
        }
    } catch (NumberFormatException e) {
        response.sendRedirect("view-employees.jsp?error=invalid_id");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Employee - Employee Management System</title>
<link rel="stylesheet" href="css/style.css">

</head>
<body>
    <%-- ## CHANGE KIYA HAI: Header ko alag file se include kiya hai --%>
    <jsp:include page="header.jsp" />
    
    <div class="container">
        <div class="card">
            <div class="card-header">
                <h3>Edit Employee - <%= employee.getName() %></h3>
            </div>
            <div class="card-body">
                <% if (request.getAttribute("errorMessage") != null) { %>
                    <div class="alert alert-danger">
                        <%= request.getAttribute("errorMessage") %>
                    </div>
                <% } %>
                
                <form action="update-employee" method="post" onsubmit="return validateForm('editEmployeeForm')" id="editEmployeeForm">
                    <input type="hidden" name="id" value="<%= employee.getId() %>">
                    
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                        <div class="form-group">
                            <label for="name">Full Name:</label>
                            <input type="text" id="name" name="name" class="form-control" 
                                   value="<%= employee.getName() %>" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="email">Email:</label>
                            <input type="email" id="email" name="email" class="form-control" 
                                   value="<%= employee.getEmail() %>" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="phone">Phone:</label>
                            <input type="text" id="phone" name="phone" class="form-control" 
                                   value="<%= employee.getPhone() %>" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="department">Department:</label>
                            <select id="department" name="department" class="form-control" required>
                                <option value="">Select Department</option>
                                <option value="IT" <%= "IT".equals(employee.getDepartment()) ? "selected" : "" %>>IT</option>
                                <option value="HR" <%= "HR".equals(employee.getDepartment()) ? "selected" : "" %>>HR</option>
                                <option value="Finance" <%= "Finance".equals(employee.getDepartment()) ? "selected" : "" %>>Finance</option>
                                <option value="Marketing" <%= "Marketing".equals(employee.getDepartment()) ? "selected" : "" %>>Marketing</option>
                                <option value="Sales" <%= "Sales".equals(employee.getDepartment()) ? "selected" : "" %>>Sales</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="position">Position:</label>
                            <input type="text" id="position" name="position" class="form-control" 
                                   value="<%= employee.getPosition() %>" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="salary">Salary:</label>
                            <input type="number" id="salary" name="salary" class="form-control" 
                                   value="<%= employee.getSalary() %>" step="0.01" required>
                        </div>
                        
                        <div class="form-group" style="grid-column: span 2;">
                            <label for="joiningDate">Joining Date:</label>
                            <input type="date" id="joiningDate" name="joiningDate" class="form-control" 
                                   value="<%= employee.getJoiningDate() %>" required>
                        </div>
                    </div>
                    
                    <div style="text-align: center; margin-top: 1.5rem;">
                        <button type="submit" class="btn btn-success">Update Employee</button>
                        <a href="view-employees.jsp" class="btn btn-primary">Back to List</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>
