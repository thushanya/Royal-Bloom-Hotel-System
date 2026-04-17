<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    boolean isEdit = request.getParameter("id") != null && !request.getParameter("id").isEmpty();
    String title = isEdit ? "Edit Room" : "Add New Room";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= title %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        .form-container { max-width: 800px; margin: 20px auto; }
        .required:after { content: " *"; color: red; }
        .amenities-group { max-height: 200px; overflow-y: auto; border: 1px solid #dee2e6; border-radius: 0.25rem; padding: 10px; }
        .form-section { background-color: #f8f9fa; border-radius: 0.5rem; padding: 1.5rem; margin-bottom: 1.5rem; }
        .form-section h5 { border-bottom: 1px solid #dee2e6; padding-bottom: 0.5rem; margin-bottom: 1.5rem; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <nav aria-label="breadcrumb" class="mb-4">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="rooms">Rooms</a></li>
                        <li class="breadcrumb-item active" aria-current="page"><%= title %></li>
                    </ol>
                </nav>
                
                <div class="card form-container">
                    <div class="card-header">
                        <h4 class="mb-0"><i class="bi bi-door-open"></i> <%= title %></h4>
                    </div>
                    <div class="card-body">
                        <form action="rooms" method="post" class="needs-validation" novalidate>
                            <input type="hidden" name="action" value="<%= isEdit ? "update" : "create" %>">
                            <c:if test="${not empty room}">
                                <input type="hidden" name="id" value="${room.id}">
                            </c:if>
                            
                            <!-- Basic Information -->
                            <div class="form-section">
                                <h5><i class="bi bi-info-circle"></i> Basic Information</h5>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="roomNumber" class="form-label required">Room Number</label>
                                        <input type="text" class="form-control" id="roomNumber" name="roomNumber" 
                                               value="${room.roomNumber}" required>
                                        <div class="invalid-feedback">
                                            Please provide a room number.
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="roomType" class="form-label required">Room Type</label>
                                        <select class="form-select" id="roomType" name="roomType" required>
                                            <option value="" disabled ${empty room ? 'selected' : ''}>Select room type</option>
                                            <c:forEach var="type" items="${roomTypes}">
                                                <option value="${type}" ${room.roomType == type ? 'selected' : ''}>${type}</option>
                                            </c:forEach>
                                        </select>
                                        <div class="invalid-feedback">
                                            Please select a room type.
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="floorNumber" class="form-label required">Floor Number</label>
                                        <select class="form-select" id="floorNumber" name="floorNumber" required>
                                            <option value="" disabled ${empty room ? 'selected' : ''}>Select floor</option>
                                            <c:forEach var="floor" items="${floors}">
                                                <option value="${floor}" ${room.floorNumber == floor ? 'selected' : ''}>Floor ${floor}</option>
                                            </c:forEach>
                                        </select>
                                        <div class="invalid-feedback">
                                            Please select a floor number.
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="status" class="form-label required">Status</label>
                                        <select class="form-select" id="status" name="status" required>
                                            <c:forEach var="status" items="${statuses}">
                                                <option value="${status}" ${room.status == status ? 'selected' : ''}>${status}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="description" class="form-label">Description</label>
                                    <textarea class="form-control" id="description" name="description" rows="3">${room.description}</textarea>
                                </div>
                            </div>
                            
                            <!-- Pricing & Capacity -->
                            <div class="form-section">
                                <h5><i class="bi bi-currency-dollar"></i> Pricing & Capacity</h5>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="pricePerNight" class="form-label required">Price per Night ($)</label>
                                        <div class="input-group">
                                            <span class="input-group-text">$</span>
                                            <input type="number" step="0.01" class="form-control" id="pricePerNight" 
                                                   name="pricePerNight" value="${room.pricePerNight}" required>
                                            <div class="invalid-feedback">
                                                Please provide a valid price.
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="maxOccupancy" class="form-label required">Maximum Occupancy</label>
                                        <select class="form-select" id="maxOccupancy" name="maxOccupancy" required>
                                            <option value="" disabled ${empty room ? 'selected' : ''}>Select occupancy</option>
                                            <c:forEach var="i" begin="1" end="10">
                                                <option value="${i}" ${room.maxOccupancy == i ? 'selected' : ''}>${i} ${i == 1 ? 'person' : 'people'}</option>
                                            </c:forEach>
                                        </select>
                                        <div class="invalid-feedback">
                                            Please select maximum occupancy.
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Amenities -->
                            <div class="form-section">
                                <h5><i class="bi bi-star"></i> Amenities</h5>
                                <p class="text-muted">Select all that apply</p>
                                
                                <div class="amenities-group">
                                    <div class="row">
                                        <c:forEach var="amenity" items="${amenitiesList}" varStatus="loop">
                                            <div class="col-md-6 mb-2">
                                                <div class="form-check">
                                                    <c:set var="amenities" value="${fn:split(room.amenities, ', ')}" />
                                                    <c:set var="amenityFound" value="false" />
                                                    <c:forEach var="a" items="${amenities}">
                                                        <c:if test="${fn:trim(a) == amenity}">
                                                            <c:set var="amenityFound" value="true" />
                                                        </c:if>
                                                    </c:forEach>
                                                    <input class="form-check-input" type="checkbox" 
                                                           name="amenities" value="${amenity}" 
                                                           id="amenity${loop.index}" ${amenityFound ? 'checked' : ''}>
                                                    <label class="form-check-label" for="amenity${loop.index}">
                                                        ${amenity}
                                                    </label>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Form Actions -->
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                                <a href="rooms" class="btn btn-outline-secondary me-md-2">
                                    <i class="bi bi-x-circle"></i> Cancel
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-save"></i> <%= isEdit ? "Update Room" : "Add Room" %>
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
        
        // Price input formatting
        document.getElementById('pricePerNight').addEventListener('change', function(e) {
            let value = parseFloat(e.target.value);
            if (!isNaN(value)) {
                e.target.value = value.toFixed(2);
            }
        });
    </script>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
