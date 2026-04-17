<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        .card { margin: 20px 0; }
        .btn-action { margin: 0 2px; }
        .status-badge { font-size: 0.8rem; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <h2 class="mt-4">Staff Management</h2>
                <a href="staff?action=new" class="btn btn-primary mb-3">
                    <i class="bi bi-person-plus"></i> Add New Staff
                </a>

                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h4>Staff List</h4>
                        <div class="input-group" style="width: 300px;">
                            <input type="text" class="form-control" placeholder="Search staff...">
                            <button class="btn btn-outline-secondary" type="button">
                                <i class="bi bi-search"></i>
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead class="table-dark">
                                    <tr>
                                        <th>ID</th>
                                        <th>Name</th>
                                        <th>Position</th>
                                        <th>Email</th>
                                        <th>Phone</th>
                                        <th>Hire Date</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="staff" items="${staffList}">
                                        <tr>
                                            <td>${staff.id}</td>
                                            <td>${staff.firstName} ${staff.lastName}</td>
                                            <td>${staff.position}</td>
                                            <td>${staff.email}</td>
                                            <td>${staff.phone}</td>
                                            <td><fmt:formatDate value="${staff.hireDate}" pattern="MMM dd, yyyy"/></td>
                                            <td>
                                                <span class="badge ${staff.isActive ? 'bg-success' : 'bg-secondary'} status-badge">
                                                    ${staff.isActive ? 'Active' : 'Inactive'}
                                                </span>
                                            </td>
                                            <td>
                                                <a href="staff?action=view&id=${staff.id}" class="btn btn-info btn-sm btn-action" 
                                                   data-bs-toggle="tooltip" title="View">
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                                <a href="staff?action=edit&id=${staff.id}" class="btn btn-warning btn-sm btn-action"
                                                   data-bs-toggle="tooltip" title="Edit">
                                                    <i class="bi bi-pencil"></i>
                                                </a>
                                                <a href="#" onclick="confirmDelete(${staff.id})" class="btn btn-danger btn-sm btn-action"
                                                   data-bs-toggle="tooltip" title="Delete">
                                                    <i class="bi bi-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty staffList}">
                                        <tr>
                                            <td colspan="8" class="text-center">No staff members found.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="card-footer text-muted">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>Total: ${fn:length(staffList)} staff members</div>
                            <div>
                                <span class="badge bg-success">${fn:length(staffList) - fn:length(staffList.stream().filter(s -> !s.isActive).toList())} Active</span>
                                <span class="badge bg-secondary">${fn:length(staffList.stream().filter(s -> !s.isActive).toList())} Inactive</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Initialize tooltips
        var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });

        // Confirm before deleting
        function confirmDelete(id) {
            if (confirm('Are you sure you want to delete this staff member?')) {
                window.location.href = 'staff?action=delete&id=' + id;
            }
        }
    </script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
