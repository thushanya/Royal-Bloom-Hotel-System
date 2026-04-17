package service;

import dao.BookingDAO;
import model.Booking;
import java.util.Date;
import java.util.List;

public class BookingService {
    private BookingDAO bookingDAO;
    
    public BookingService() {
        this.bookingDAO = new BookingDAO();
    }
    
    public boolean createBooking(Booking booking) {
        if (!isValidBooking(booking)) {
            return false;
        }
        
        if (!isRoomAvailable(booking)) {
            return false;
        }
        
        // Calculate total amount based on room rate and number of nights
        double roomRate = getRoomRate(booking.getRoomNumber());
        long nights = calculateNights(booking.getCheckIn(), booking.getCheckOut());
        double totalAmount = roomRate * nights * booking.getNumRooms();
        booking.setTotalAmount(totalAmount);
        
        return bookingDAO.addBooking(booking);
    }
    
    public boolean updateBooking(Booking booking) {
        if (!isValidBooking(booking)) {
            return false;
        }
        
        if (!isRoomAvailable(booking, booking.getId())) {
            return false;
        }
        
        // Recalculate total amount if dates or room number changed
        double roomRate = getRoomRate(booking.getRoomNumber());
        long nights = calculateNights(booking.getCheckIn(), booking.getCheckOut());
        double totalAmount = roomRate * nights * booking.getNumRooms();
        booking.setTotalAmount(totalAmount);
        
        return bookingDAO.updateBooking(booking);
    }
    
    public boolean cancelBooking(int bookingId) {
        return bookingDAO.cancelBooking(bookingId);
    }
    
    public Booking getBookingById(int bookingId) {
        return bookingDAO.getBookingById(bookingId);
    }
    
    public List<Booking> getAllBookings() {
        return bookingDAO.getAllBookings();
    }
    
    public List<Booking> getBookingsByGuestEmail(String email) {
        return bookingDAO.getBookingsByGuestEmail(email);
    }
    
    public List<Booking> getBookingsByDateRange(Date startDate, Date endDate) {
        if (startDate == null || endDate == null || startDate.after(endDate)) {
            throw new IllegalArgumentException("Invalid date range");
        }
        return bookingDAO.getBookingsByDateRange(startDate, endDate);
    }
    
    public boolean isRoomAvailable(Booking booking) {
        return bookingDAO.isRoomAvailable(
            booking.getRoomNumber(),
            booking.getCheckIn(),
            booking.getCheckOut(),
            null
        );
    }
    
    public boolean isRoomAvailable(Booking booking, Integer excludeBookingId) {
        return bookingDAO.isRoomAvailable(
            booking.getRoomNumber(),
            booking.getCheckIn(),
            booking.getCheckOut(),
            excludeBookingId
        );
    }
    
    private boolean isValidBooking(Booking booking) {
        if (booking == null) {
            return false;
        }
        
        // Check required fields
        if (booking.getHotelName() == null || booking.getHotelName().trim().isEmpty() ||
            booking.getRoomNumber() == null || booking.getRoomNumber().trim().isEmpty() ||
            booking.getGuestName() == null || booking.getGuestName().trim().isEmpty() ||
            booking.getGuestEmail() == null || booking.getGuestEmail().trim().isEmpty() ||
            booking.getGuestPhone() == null || booking.getGuestPhone().trim().isEmpty() ||
            booking.getCheckIn() == null || booking.getCheckOut() == null) {
            return false;
        }
        
        // Check date validity
        Date now = new Date();
        if (booking.getCheckIn().before(now) || 
            booking.getCheckOut().before(booking.getCheckIn())) {
            return false;
        }
        
        // Check number of rooms
        if (booking.getNumRooms() <= 0) {
            return false;
        }
        
        return true;
    }
    
    private long calculateNights(Date checkIn, Date checkOut) {
        long diffInMillies = checkOut.getTime() - checkIn.getTime();
        return diffInMillies / (1000 * 60 * 60 * 24); // Convert to days
    }
    
    // This method should be implemented to fetch room rates from your database
    // For now, it returns a default value
    private double getRoomRate(String roomNumber) {
        // TODO: Implement actual room rate lookup from database
        return 100.0; // Default rate
    }
}
