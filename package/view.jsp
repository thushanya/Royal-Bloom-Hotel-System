<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Package Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        .card { max-width: 800px; margin: 20px auto; }
        .status-badge { font-size: 1rem; padding: 0.5rem 1rem; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h4>Package Details</h4>
                        <a href="packages" class="btn btn-outline-secondary">
                            <i class="bi bi-arrow-left"></i> Back to List
                        </a>
                    </div>
                    <div class="card-body">
                        <div class="row mb-4">
                            <div class="col-md-8">
                                <h2>${pkg.name}</h2>
                                <span class="badge ${pkg.isActive ? 'bg-success' : 'bg-secondary'} status-badge">
                                    ${pkg.isActive ? 'Active' : 'Inactive'}
                                </span>
                            </div>
                            <div class="col-md-4 text-end">
                                <h3 class="text-primary">$${pkg.price}</h3>
                                <p class="text-muted">for ${pkg.duration} days</p>
                            </div>
                        </div>
                        
                        <div class="mb-4">
                            <h5>Description</h5>
                            <p class="lead">${pkg.description}</p>
                        </div>
                        
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                            <a href="packages?action=edit&id=${pkg.id}" class="btn btn-warning me-md-2">
                                <i class="bi bi-pencil"></i> Edit Package
                            </a>
                            <a href="packages" class="btn btn-outline-secondary">
                                <i class="bi bi-list-ul"></i> View All Packages
                            </a>
                        </div>
                    </div>
                    <div class="card-footer text-muted">
                        <small>Package ID: ${pkg.id}</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
