<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Details - Hotel Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #f8f9fa;
            padding-top: 2rem;
        }
        .booking-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.05);
            overflow: hidden;
        }
        .booking-header {
            background: linear-gradient(135deg, #6c5ce7, #a29bfe);
            color: white;
            padding: 1.5rem;
            margin-bottom: 2rem;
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
        .status-cancelled {
            background-color: #f8d7da;
            color: #842029;
        }
        .status-completed {
            background-color: #cfe2ff;
            color: #084298;
        }
        .detail-item {
            padding: 1rem 0;
            border-bottom: 1px solid #eee;
        }
        .detail-item:last-child {
            border-bottom: none;
        }
        .detail-label {
            font-weight: 600;
            color: #6c757d;
            margin-bottom: 0.25rem;
        }
        .detail-value {
            font-size: 1.1rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-md-8 mx-auto">
                <div class="booking-card">
                    <div class="booking-header">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h2 class="h4 mb-0">Booking #${booking.id}</h2>
                                <span class="status-badge status-${booking.status.toLowerCase()}">
                                    ${booking.status}
                                </span>
                            </div>
                            <div class="btn-group">
                                <a href="booking" class="btn btn-outline-light btn-sm">
                                    <i class="bi bi-arrow-left"></i> Back to Bookings
                                </a>
                                <c:if test="${booking.status == 'CONFIRMED'}">
                                    <a href="booking?action=edit&id=${booking.id}" class="btn btn-light btn-sm ms-2">
                                        <i class="bi bi-pencil"></i> Edit
                                    </a>
                                    <button type="button" class="btn btn-danger btn-sm ms-2" data-bs-toggle="modal" data-bs-target="#cancelModal">
                                        <i class="bi bi-x-circle"></i> Cancel
                                    </button>
                                </c:if>
                            </div>
                        </div>
                    </div>
                    
                    <div class="p-4">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Guest Name</div>
                                    <div class="detail-value">${booking.guestName}</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Email</div>
                                    <div class="detail-value">${booking.guestEmail}</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Phone</div>
                                    <div class="detail-value">${booking.guestPhone}</div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Hotel</div>
                                    <div class="detail-value">${booking.hotelName}</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Room Number</div>
                                    <div class="detail-value">${booking.roomNumber}</div>
                                </div>
                                <div class="detail-item">
                                    <div class="detail-label">Number of Rooms</div>
                                    <div class="detail-value">${booking.numRooms}</div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="row mt-4">
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Check-in Date</div>
                                    <div class="detail-value">
                                        <i class="bi bi-calendar-check"></i> 
                                        <fmt:formatDate value="${booking.checkIn}" pattern="EEEE, MMMM d, yyyy"/>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Check-out Date</div>
                                    <div class="detail-value">
                                        <i class="bi bi-calendar-x"></i> 
                                        <fmt:formatDate value="${booking.checkOut}" pattern="EEEE, MMMM d, yyyy"/>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <c:if test="${not empty booking.specialRequests}">
                            <div class="detail-item mt-4">
                                <div class="detail-label">Special Requests</div>
                                <div class="detail-value">${booking.specialRequests}</div>
                            </div>
                        </c:if>
                        
                        <div class="row mt-4">
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Booking Date</div>
                                    <div class="detail-value">
                                        <fmt:formatDate value="${booking.createdAt}" pattern="MMM d, yyyy hh:mm a"/>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-item">
                                    <div class="detail-label">Total Amount</div>
                                    <div class="detail-value h5 text-primary">
                                        $<fmt:formatNumber value="${booking.totalAmount}" minFractionDigits="2" maxFractionDigits="2"/>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="mt-4 d-flex justify-content-between">
                    <a href="booking" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Back to All Bookings
                    </a>
                    <div>
                        <c:if test="${booking.status == 'CONFIRMED'}">
                            <a href="booking?action=edit&id=${booking.id}" class="btn btn-primary">
                                <i class="bi bi-pencil"></i> Edit Booking
                            </a>
                            <button type="button" class="btn btn-outline-danger ms-2" data-bs-toggle="modal" data-bs-target="#cancelModal">
                                <i class="bi bi-x-circle"></i> Cancel Booking
                            </button>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Cancel Confirmation Modal -->
    <div class="modal fade" id="cancelModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Cancel Booking #${booking.id}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>Are you sure you want to cancel this booking? This action cannot be undone.</p>
                    <div class="alert alert-warning">
                        <i class="bi bi-exclamation-triangle-fill"></i>
                        Cancellation may be subject to our cancellation policy.
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <a href="booking?action=cancel&id=${booking.id}" class="btn btn-danger">
                        <i class="bi bi-x-circle"></i> Confirm Cancellation
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
