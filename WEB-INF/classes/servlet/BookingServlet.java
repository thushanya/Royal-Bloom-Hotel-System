package servlet;

import model.Booking;
import service.BookingService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookingService bookingService;
    private SimpleDateFormat dateFormat;
    
    @Override
    public void init() throws ServletException {
        super.init();
        this.bookingService = new BookingService();
        this.dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if (action == null) {
                // Default action: show all bookings
                request.setAttribute("bookings", bookingService.getAllBookings());
                request.getRequestDispatcher("/booking/bookings.jsp").forward(request, response);
            } else {
                switch (action.toLowerCase()) {
                    case "view":
                        viewBooking(request, response);
                        break;
                    case "new":
                        showBookingForm(request, response);
                        break;
                    case "edit":
                        showEditForm(request, response);
                        break;
                    case "cancel":
                        cancelBooking(request, response);
                        break;
                    default:
                        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
                }
            }
        } catch (Exception e) {
            handleError(request, response, "Error processing request: " + e.getMessage(), e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if (action == null) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action parameter is required");
                return;
            }
            
            switch (action.toLowerCase()) {
                case "create":
                    createBooking(request, response);
                    break;
                case "update":
                    updateBooking(request, response);
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
            }
        } catch (Exception e) {
            handleError(request, response, "Error processing request: " + e.getMessage(), e);
        }
    }
    
    private void viewBooking(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Booking booking = bookingService.getBookingById(id);
            
            if (booking == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Booking not found");
                return;
            }
            
            request.setAttribute("booking", booking);
            request.getRequestDispatcher("/booking/view-booking.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid booking ID");
        }
    }
    
    private void showBookingForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/booking/book-hotel.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Booking booking = bookingService.getBookingById(id);
            
            if (booking == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Booking not found");
                return;
            }
            
            request.setAttribute("booking", booking);
            request.getRequestDispatcher("/booking/edit-booking.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid booking ID");
        }
    }
    
    private void createBooking(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, ParseException {
        
        Booking booking = createBookingFromRequest(request);
        
        if (bookingService.createBooking(booking)) {
            response.sendRedirect("booking?action=view&id=" + booking.getId() + "&success=true");
        } else {
            request.setAttribute("error", "Failed to create booking. The room may not be available for the selected dates.");
            request.setAttribute("booking", booking);
            request.getRequestDispatcher("/booking/book-hotel.jsp").forward(request, response);
        }
    }
    
    private void updateBooking(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException, ParseException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Booking booking = createBookingFromRequest(request);
            booking.setId(id);
            
            if (bookingService.updateBooking(booking)) {
                response.sendRedirect("booking?action=view&id=" + id + "&updated=true");
            } else {
                request.setAttribute("error", "Failed to update booking. The room may not be available for the selected dates.");
                request.setAttribute("booking", booking);
                request.getRequestDispatcher("/booking/edit-booking.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid booking ID");
        }
    }
    
    private void cancelBooking(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            
            if (bookingService.cancelBooking(id)) {
                response.sendRedirect("booking?cancelled=true");
            } else {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Failed to cancel booking");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid booking ID");
        }
    }
    
    private Booking createBookingFromRequest(HttpServletRequest request) throws ParseException {
        Booking booking = new Booking();
        
        booking.setHotelName(request.getParameter("hotelName"));
        booking.setRoomNumber(request.getParameter("roomNumber"));
        booking.setGuestName(request.getParameter("guestName"));
        booking.setGuestEmail(request.getParameter("guestEmail"));
        booking.setGuestPhone(request.getParameter("guestPhone"));
        
        // Parse dates
        Date checkIn = dateFormat.parse(request.getParameter("checkIn"));
        Date checkOut = dateFormat.parse(request.getParameter("checkOut"));
        booking.setCheckIn(checkIn);
        booking.setCheckOut(checkOut);
        
        booking.setNumRooms(Integer.parseInt(request.getParameter("numRooms")));
        booking.setSpecialRequests(request.getParameter("specialRequests"));
        
        return booking;
    }
    
    private void handleError(HttpServletRequest request, HttpServletResponse response, 
                            String message, Throwable e) throws ServletException, IOException {
        
        e.printStackTrace();
        request.setAttribute("error", message);
        request.getRequestDispatcher("/booking/error.jsp").forward(request, response);
    }
}
