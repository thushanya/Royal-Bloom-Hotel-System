<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Booking - Hotel Management System</title>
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
            padding-bottom: 1rem;
            border-bottom: 1px solid #eee;
        }
        .status-badge {
            padding: 0.35em 0.65em;
            font-size: 0.75em;
            font-weight: 700;
            line-height: 1;
            text-align: center;
            white-space: nowrap;
            vertical-align: baseline;
            border-radius: 0.25rem;
            text-transform: capitalize;
        }
        .status-confirmed {
            background-color: #d1e7dd;
            color: #0f5132;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2>Edit Booking #${booking.id}</h2>
                    <span class="status-badge status-${booking.status.toLowerCase()}">
                        ${booking.status}
                    </span>
                </div>
                
                <div class="booking-form">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>
                    
                    <form action="booking" method="post" id="editBookingForm">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="id" value="${booking.id}">
                        
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <h5 class="mb-3">Booking Details</h5>
                                
                                <div class="mb-3">
                                    <label for="hotelName" class="form-label">Hotel Name</label>
                                    <input type="text" class="form-control" id="hotelName" name="hotelName" 
                                           value="${booking.hotelName}" required>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="roomNumber" class="form-label">Room Number</label>
                                            <input type="text" class="form-control" id="roomNumber" name="roomNumber" 
                                                   value="${booking.roomNumber}" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="numRooms" class="form-label">Number of Rooms</label>
                                            <input type="number" class="form-control" id="numRooms" name="numRooms" 
                                                   min="1" value="${booking.numRooms}" required>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="checkIn" class="form-label">Check-in Date</label>
                                            <input type="date" class="form-control datepicker" id="checkIn" 
                                                   name="checkIn" value="<fmt:formatDate value='${booking.checkIn}' pattern='yyyy-MM-dd'/>" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="checkOut" class="form-label">Check-out Date</label>
                                            <input type="date" class="form-control datepicker" id="checkOut" 
                                                   name="checkOut" value="<fmt:formatDate value='${booking.checkOut}' pattern='yyyy-MM-dd'/>" required>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="specialRequests" class="form-label">Special Requests</label>
                                    <textarea class="form-control" id="specialRequests" name="specialRequests" 
                                              rows="3">${booking.specialRequests}</textarea>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <h5 class="mb-3">Guest Information</h5>
                                
                                <div class="mb-3">
                                    <label for="guestName" class="form-label">Full Name</label>
                                    <input type="text" class="form-control" id="guestName" name="guestName" 
                                           value="${booking.guestName}" required>
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="guestEmail" class="form-label">Email</label>
                                            <input type="email" class="form-control" id="guestEmail" name="guestEmail" 
                                                   value="${booking.guestEmail}" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="mb-3">
                                            <label for="guestPhone" class="form-label">Phone</label>
                                            <input type="tel" class="form-control" id="guestPhone" name="guestPhone" 
                                                   value="${booking.guestPhone}" required>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="card mt-4">
                                    <div class="card-body">
                                        <h6 class="card-title">Booking Summary</h6>
                                        <div class="d-flex justify-content-between mb-2">
                                            <span>Room Rate:</span>
                                            <span>$<fmt:formatNumber value="${booking.totalAmount / (booking.numRooms * 1)}" minFractionDigits="2" maxFractionDigits="2"/> per night</span>
                                        </div>
                                        <div class="d-flex justify-content-between mb-2">
                                            <span>Number of Nights:</span>
                                            <span>${(booking.checkOut.time - booking.checkIn.time) / (1000 * 60 * 60 * 24)}</span>
                                        </div>
                                        <div class="d-flex justify-content-between fw-bold">
                                            <span>Total Amount:</span>
                                            <span>$<fmt:formatNumber value="${booking.totalAmount}" minFractionDigits="2" maxFractionDigits="2"/></span>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                                    <a href="booking?action=view&id=${booking.id}" class="btn btn-outline-secondary me-md-2">
                                        Cancel
                                    </a>
                                    <button type="submit" class="btn btn-primary">
                                        <i class="bi bi-save"></i> Update Booking
                                    </button>
                                </div>
                            </div>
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
        document.getElementById('editBookingForm').addEventListener('submit', function(e) {
            const checkIn = new Date(document.getElementById('checkIn').value);
            const checkOut = new Date(document.getElementById('checkOut').value);
            
            if (checkIn >= checkOut) {
                e.preventDefault();
                alert('Check-out date must be after check-in date');
                return false;
            }
            
            return true;
        });
        
        // Recalculate total when dates or room count changes
        function updateTotal() {
            // This is a simplified calculation - in a real app, you'd fetch room rates from the server
            const roomRate = ${booking.totalAmount / (booking.numRooms * ((booking.checkOut.time - booking.checkIn.time) / (1000 * 60 * 60 * 24)))};
            const numNights = (new Date(document.getElementById('checkOut').value) - new Date(document.getElementById('checkIn').value)) / (1000 * 60 * 60 * 24);
            const numRooms = parseInt(document.getElementById('numRooms').value);
            const total = roomRate * numNights * numRooms;
            
            // Update the displayed total
            document.querySelector('.card .fw-bold span:last-child').textContent = '$' + total.toFixed(2);
        }
        
        // Add event listeners
        document.getElementById('checkIn').addEventListener('change', updateTotal);
        document.getElementById('checkOut').addEventListener('change', updateTotal);
        document.getElementById('numRooms').addEventListener('change', updateTotal);
    </script>
</body>
</html>
