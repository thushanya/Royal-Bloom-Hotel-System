<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book a Room - Hotel Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            padding-top: 2rem;
        }
        .booking-form {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-header {
            text-align: center;
            margin-bottom: 2rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="booking-form">
                    <div class="form-header">
                        <h2>Book a Room</h2>
                        <p class="text-muted">Fill in the details below to make a reservation</p>
                    </div>
                    
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>
                    
                    <form action="booking" method="post" id="bookingForm">
                        <input type="hidden" name="action" value="create">
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="hotelName" class="form-label">Hotel Name</label>
                                <input type="text" class="form-control" id="hotelName" name="hotelName" required>
                            </div>
                            <div class="col-md-6">
                                <label for="roomNumber" class="form-label">Room Number</label>
                                <input type="text" class="form-control" id="roomNumber" name="roomNumber" required>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label for="checkIn" class="form-label">Check-in Date</label>
                                <input type="date" class="form-control datepicker" id="checkIn" name="checkIn" required>
                            </div>
                            <div class="col-md-4">
                                <label for="checkOut" class="form-label">Check-out Date</label>
                                <input type="date" class="form-control datepicker" id="checkOut" name="checkOut" required>
                            </div>
                            <div class="col-md-4">
                                <label for="numRooms" class="form-label">Number of Rooms</label>
                                <input type="number" class="form-control" id="numRooms" name="numRooms" min="1" value="1" required>
                            </div>
                        </div>
                        
                        <h5 class="mt-4 mb-3">Guest Information</h5>
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="guestName" class="form-label">Full Name</label>
                                <input type="text" class="form-control" id="guestName" name="guestName" required>
                            </div>
                            <div class="col-md-6">
                                <label for="guestEmail" class="form-label">Email</label>
                                <input type="email" class="form-control" id="guestEmail" name="guestEmail" required>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="guestPhone" class="form-label">Phone Number</label>
                            <input type="tel" class="form-control" id="guestPhone" name="guestPhone" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="specialRequests" class="form-label">Special Requests</label>
                            <textarea class="form-control" id="specialRequests" name="specialRequests" rows="3"></textarea>
                        </div>
                        
                        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                            <a href="dashboard.jsp" class="btn btn-outline-secondary me-md-2">Cancel</a>
                            <button type="submit" class="btn btn-primary">Book Now</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>
    <script>
        // Initialize date picker
        flatpickr(".datepicker", {
            minDate: "today",
            dateFormat: "Y-m-d"
        });
        
        // Form validation
        document.getElementById('bookingForm').addEventListener('submit', function(e) {
            const checkIn = new Date(document.getElementById('checkIn').value);
            const checkOut = new Date(document.getElementById('checkOut').value);
            
            if (checkIn >= checkOut) {
                e.preventDefault();
                alert('Check-out date must be after check-in date');
                return false;
            }
            
            return true;
        });
    </script>
</body>
</html>
