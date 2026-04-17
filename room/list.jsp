<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Room Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        .card { margin: 20px 0; }
        .room-card { transition: transform 0.2s; }
        .room-card:hover { transform: translateY(-5px); }
        .status-badge { font-size: 0.8rem; padding: 0.35rem 0.65rem; }
        .room-type { color: #6c757d; font-weight: 500; }
        .room-price { font-size: 1.1rem; font-weight: 600; color: #0d6efd; }
        .room-occupancy { font-size: 0.9rem; }
        .filter-section { background-color: #f8f9fa; padding: 1rem; border-radius: 0.5rem; margin-bottom: 1.5rem; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <h2 class="mt-4">Room Management</h2>
                
                <div class="d-flex justify-content-between mb-3">
                    <div>
                        <a href="rooms?action=new" class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> Add New Room
                        </a>
                        <a href="rooms?action=available" class="btn btn-outline-success ms-2">
                            <i class="bi bi-check-circle"></i> View Available
                        </a>
                    </div>
                    <div class="input-group" style="width: 300px;">
                        <input type="text" class="form-control" placeholder="Search rooms...">
                        <button class="btn btn-outline-secondary" type="button">
                            <i class="bi bi-search"></i>
                        </button>
                    </div>
                </div>

                <!-- Filters -->
                <div class="filter-section mb-4">
                    <h5><i class="bi bi-funnel"></i> Filters</h5>
                    <form class="row g-3">
                        <div class="col-md-3">
                            <select class="form-select" id="roomTypeFilter">
                                <option value="" selected>All Room Types</option>
                                <c:forEach var="type" items="${roomTypes}">
                                    <option value="${type}">${type}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <select class="form-select" id="statusFilter">
                                <option value="" selected>All Statuses</option>
                                <c:forEach var="status" items="${statuses}">
                                    <option value="${status}">${status}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <select class="form-select" id="floorFilter">
                                <option value="" selected>All Floors</option>
                                <c:forEach var="floor" items="${floors}">
                                    <option value="${floor}">Floor ${floor}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <button type="submit" class="btn btn-primary w-100">Apply Filters</button>
                        </div>
                    </form>
                </div>

                <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                    <c:forEach var="room" items="${rooms}">
                        <div class="col">
                            <div class="card h-100 room-card shadow-sm">
                                <div class="card-header d-flex justify-content-between align-items-center">
                                    <h5 class="mb-0">Room ${room.roomNumber}</h5>
                                    <span class="badge ${room.statusBadgeClass} status-badge">
                                        ${room.status}
                                    </span>
                                </div>
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center mb-2">
                                        <span class="room-type">${room.roomType}</span>
                                        <span class="room-price">
                                            <fmt:formatNumber value="${room.pricePerNight}" type="currency" currencyCode="USD"/>
                                            <small class="text-muted">/night</small>
                                        </span>
                                    </div>
                                    <div class="room-occupancy mb-3">
                                        <i class="bi bi-people"></i> ${room.maxOccupancy} persons
                                        <span class="ms-3">
                                            <i class="bi bi-building"></i> Floor ${room.floorNumber}
                                        </span>
                                    </div>
                                    <p class="card-text text-muted small">
                                        ${room.description}
                                    </p>
                                    <div class="amenities mb-3">
                                        <small class="text-muted">
                                            <i class="bi bi-tags"></i> 
                                            ${not empty room.amenities ? room.amenities : 'No amenities specified'}
                                        </small>
                                    </div>
                                </div>
                                <div class="card-footer bg-transparent">
                                    <div class="d-flex justify-content-between">
                                        <a href="rooms?action=view&id=${room.id}" class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-eye"></i> View
                                        </a>
                                        <div>
                                            <a href="rooms?action=edit&id=${room.id}" class="btn btn-sm btn-outline-secondary">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <a href="#" onclick="return confirmDelete(${room.id})" class="btn btn-sm btn-outline-danger ms-1">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <c:if test="${empty rooms}">
                        <div class="col-12">
                            <div class="alert alert-info">
                                <i class="bi bi-info-circle"></i> No rooms found. 
                                <a href="rooms?action=new" class="alert-link">Add a new room</a> to get started.
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Confirm before deleting
        function confirmDelete(roomId) {
            if (confirm('Are you sure you want to delete this room? This action cannot be undone.')) {
                window.location.href = 'rooms?action=delete&id=' + roomId;
            }
            return false;
        }

        // Apply filters from URL parameters
        document.addEventListener('DOMContentLoaded', function() {
            const urlParams = new URLSearchParams(window.location.search);
            const status = urlParams.get('status');
            const type = urlParams.get('type');
            const floor = urlParams.get('floor');

            if (status) document.getElementById('statusFilter').value = status;
            if (type) document.getElementById('roomTypeFilter').value = type;
            if (floor) document.getElementById('floorFilter').value = floor;
        });
    </script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
