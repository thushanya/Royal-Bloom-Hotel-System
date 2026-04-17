<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    boolean isEdit = request.getParameter("id") != null && !request.getParameter("id").isEmpty();
    String title = isEdit ? "Edit Staff Member" : "Add New Staff Member";
    Staff staff = (Staff) request.getAttribute("staff");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= title %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .form-container { max-width: 800px; margin: 20px auto; }
        .required:after { content: " *"; color: red; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card form-container">
                    <div class="card-header">
                        <h4><%= title %></h4>
                    </div>
                    <div class="card-body">
                        <form action="staff" method="post" class="needs-validation" novalidate>
                            <input type="hidden" name="action" value="<%= isEdit ? "update" : "create" %>">
                            <c:if test="${not empty staff}">
                                <input type="hidden" name="id" value="${staff.id}">
                            </c:if>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="firstName" class="form-label required">First Name</label>
                                    <input type="text" class="form-control" id="firstName" name="firstName" 
                                           value="${staff.firstName}" required>
                                    <div class="invalid-feedback">
                                        Please provide a first name.
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label for="lastName" class="form-label required">Last Name</label>
                                    <input type="text" class="form-control" id="lastName" name="lastName" 
                                           value="${staff.lastName}" required>
                                    <div class="invalid-feedback">
                                        Please provide a last name.
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="email" class="form-label required">Email</label>
                                    <input type="email" class="form-control" id="email" name="email" 
                                           value="${staff.email}" required>
                                    <div class="invalid-feedback">
                                        Please provide a valid email address.
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label for="phone" class="form-label required">Phone</label>
                                    <input type="tel" class="form-control" id="phone" name="phone" 
                                           value="${staff.phone}" required>
                                    <div class="invalid-feedback">
                                        Please provide a phone number.
                                    </div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="address" class="form-label">Address</label>
                                <textarea class="form-control" id="address" name="address" rows="2">${staff.address}</textarea>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="position" class="form-label required">Position</label>
                                    <select class="form-select" id="position" name="position" required>
                                        <option value="" disabled ${empty staff ? 'selected' : ''}>Select position</option>
                                        <option value="Manager" ${staff.position == 'Manager' ? 'selected' : ''}>Manager</option>
                                        <option value="Receptionist" ${staff.position == 'Receptionist' ? 'selected' : ''}>Receptionist</option>
                                        <option value="Housekeeping" ${staff.position == 'Housekeeping' ? 'selected' : ''}>Housekeeping</option>
                                        <option value="Chef" ${staff.position == 'Chef' ? 'selected' : ''}>Chef</option>
                                        <option value="Waiter" ${staff.position == 'Waiter' ? 'selected' : ''}>Waiter</option>
                                        <option value="Other" ${staff.position == 'Other' ? 'selected' : ''}>Other</option>
                                    </select>
                                    <div class="invalid-feedback">
                                        Please select a position.
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label for="salary" class="form-label required">Salary</label>
                                    <div class="input-group">
                                        <span class="input-group-text">$</span>
                                        <input type="number" step="0.01" class="form-control" id="salary" 
                                               name="salary" value="${staff.salary}" required>
                                        <div class="invalid-feedback">
                                            Please provide a valid salary.
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="hireDate" class="form-label required">Hire Date</label>
                                    <input type="date" class="form-control" id="hireDate" name="hireDate" 
                                           value="<fmt:formatDate value='${staff.hireDate}' pattern='yyyy-MM-dd'/>" 
                                           required>
                                    <div class="invalid-feedback">
                                        Please provide a hire date.
                                    </div>
                                </div>
                                <div class="col-md-6 d-flex align-items-end">
                                    <div class="form-check form-switch">
                                        <input class="form-check-input" type="checkbox" id="isActive" 
                                               name="isActive" ${staff.isActive ? 'checked' : ''}>
                                        <label class="form-check-label" for="isActive">Active Employee</label>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                                <a href="staff" class="btn btn-secondary me-md-2">Cancel</a>
                                <button type="submit" class="btn btn-primary">
                                    <%= isEdit ? "Update Staff" : "Add Staff" %>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Form validation
        (function () {
            'use strict'
            
            // Fetch all the forms we want to apply custom Bootstrap validation styles to
            var forms = document.querySelectorAll('.needs-validation')
            
            // Loop over them and prevent submission
            Array.prototype.slice.call(forms)
                .forEach(function (form) {
                    form.addEventListener('submit', function (event) {
                        if (!form.checkValidity()) {
                            event.preventDefault()
                            event.stopPropagation()
                        }
                        
                        form.classList.add('was-validated')
                    }, false)
                })
        })()
        
        // Set minimum date for hire date to today
        document.addEventListener('DOMContentLoaded', function() {
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('hireDate').setAttribute('max', today);
        });
    </script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
