<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Package Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        .card { margin: 20px 0; }
        .btn-action { margin: 0 2px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <h2 class="mt-4">Package Management</h2>
                <a href="packages?action=new" class="btn btn-primary mb-3">
                    <i class="bi bi-plus-circle"></i> Add New Package
                </a>

                <div class="card">
                    <div class="card-header">
                        <h4>Package List</h4>
                    </div>
                    <div class="card-body">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Price</th>
                                    <th>Duration (Days)</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="pkg" items="${packages}">
                                    <tr>
                                        <td>${pkg.id}</td>
                                        <td>${pkg.name}</td>
                                        <td>$${pkg.price}</td>
                                        <td>${pkg.duration}</td>
                                        <td>
                                            <span class="badge ${pkg.isActive ? 'bg-success' : 'bg-secondary'}">
                                                ${pkg.isActive ? 'Active' : 'Inactive'}
                                            </span>
                                        </td>
                                        <td>
                                            <a href="packages?action=view&id=${pkg.id}" class="btn btn-info btn-sm btn-action">
                                                <i class="bi bi-eye"></i>
                                            </a>
                                            <a href="packages?action=edit&id=${pkg.id}" class="btn btn-warning btn-sm btn-action">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <a href="#" onclick="confirmDelete(${pkg.id})" class="btn btn-danger btn-sm btn-action">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function confirmDelete(id) {
            if (confirm('Are you sure you want to delete this package?')) {
                window.location.href = 'packages?action=delete&id=' + id;
            }
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
