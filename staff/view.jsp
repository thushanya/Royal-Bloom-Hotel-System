<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        .profile-header {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
            border-radius: 0.5rem;
        }
        .profile-img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            border: 5px solid white;
            object-fit: cover;
        }
        .detail-card {
            margin-bottom: 1.5rem;
            border: none;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
        }
        .detail-card .card-header {
            background-color: #f8f9fa;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Profile Header -->
        <div class="profile-header text-center">
            <div class="d-flex justify-content-center mb-3">
                <div class="bg-white rounded-circle p-1">
                    <img src="https://ui-avatars.com/api/?name=${staff.firstName}+${staff.lastName}&background=6c757d&color=fff&size=150" 
                         alt="Profile" class="profile-img">
                </div>
            </div>
            <h2>${staff.firstName} ${staff.lastName}</h2>
            <h5 class="mb-0">${staff.position}</h5>
            <span class="badge ${staff.isActive ? 'bg-success' : 'bg-secondary'}">
                ${staff.isActive ? 'Active' : 'Inactive'}
            </span>
        </div>

        <div class="row">
            <div class="col-md-4">
                <!-- Contact Information -->
                <div class="card detail-card">
                    <div class="card-header">
                        <i class="bi bi-person-lines-fill me-2"></i>Contact Information
                    </div>
                    <div class="card-body">
                        <p class="mb-2">
                            <i class="bi bi-envelope me-2"></i>
                            <a href="mailto:${staff.email}">${staff.email}</a>
                        </p>
                        <p class="mb-2">
                            <i class="bi bi-telephone me-2"></i>
                            <a href="tel:${staff.phone}">${staff.phone}</a>
                        </p>
                        <p class="mb-0">
                            <i class="bi bi-geo-alt me-2"></i>
                            ${staff.address}
                        </p>
                    </div>
                </div>

                <!-- Employment Details -->
                <div class="card detail-card">
                    <div class="card-header">
                        <i class="bi bi-briefcase me-2"></i>Employment Details
                    </div>
                    <div class="card-body">
                        <div class="mb-2">
                            <h6 class="text-muted mb-1">Position</h6>
                            <p class="mb-0">${staff.position}</p>
                        </div>
                        <div class="mb-2">
                            <h6 class="text-muted mb-1">Hire Date</h6>
                            <p class="mb-0"><fmt:formatDate value="${staff.hireDate}" pattern="MMMM d, yyyy"/></p>
                        </div>
                        <div>
                            <h6 class="text-muted mb-1">Salary</h6>
                            <p class="mb-0"><fmt:formatNumber value="${staff.salary}" type="currency" currencyCode="USD"/></p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-8">
                <!-- Staff Notes -->
                <div class="card detail-card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <span><i class="bi bi-journal-text me-2"></i>Notes</span>
                        <button class="btn btn-sm btn-outline-primary">
                            <i class="bi bi-plus"></i> Add Note
                        </button>
                    </div>
                    <div class="card-body">
                        <div class="alert alert-info">
                            No notes available. Click 'Add Note' to add a new note.
                        </div>
                    </div>
                </div>

                <!-- Recent Activity -->
                <div class="card detail-card">
                    <div class="card-header">
                        <i class="bi bi-activity me-2"></i>Recent Activity
                    </div>
                    <div class="card-body">
                        <ul class="list-group list-group-flush">
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="mb-1">Profile Updated</h6>
                                    <small class="text-muted">Today, 10:30 AM</small>
                                </div>
                                <span class="badge bg-light text-dark">System</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="mb-1">Salary Updated</h6>
                                    <small class="text-muted">December 10, 2023</small>
                                </div>
                                <span class="badge bg-light text-dark">Admin</span>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4 mb-5">
            <a href="staff" class="btn btn-outline-secondary me-md-2">
                <i class="bi bi-arrow-left"></i> Back to List
            </a>
            <a href="staff?action=edit&id=${staff.id}" class="btn btn-warning me-md-2">
                <i class="bi bi-pencil"></i> Edit Profile
            </a>
            <a href="#" class="btn btn-danger" onclick="return confirm('Are you sure you want to delete this staff member?')">
                <i class="bi bi-trash"></i> Delete
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
