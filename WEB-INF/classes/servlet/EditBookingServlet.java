package servlet;

import dao.BookingDAO;
import model.Booking;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/EditBookingServlet")
public class EditBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int id = 0;

    // Debugging information
        String bookingIdParam = request.getParameter("bookingId");
        System.out.println("Booking ID from form: " + bookingIdParam);

        if (bookingIdParam == null || bookingIdParam.isEmpty()) {
            System.out.println("Booking ID is null or empty!");
            response.sendRedirect("booking/view-booking.jsp?status=error");
            return;
        }
    
    try {
        id = Integer.parseInt(request.getParameter("bookingId"));
    } catch (NumberFormatException e) {
        System.out.println("Error: Booking ID is not valid or is null.");
        response.sendRedirect("booking/view-booking.jsp?status=error");
        return;
    }

    String hotelName = request.getParameter("hotelName");
    String checkIn = request.getParameter("checkIn");
    String checkOut = request.getParameter("checkOut");
    int rooms = Integer.parseInt(request.getParameter("rooms"));

    try {
        SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
        Booking updatedBooking = new Booking();
        updatedBooking.setId(id);
        updatedBooking.setHotelName(hotelName);
        updatedBooking.setRoomNumber(request.getParameter("roomNumber"));
        updatedBooking.setGuestName(request.getParameter("guestName"));
        updatedBooking.setGuestEmail(request.getParameter("guestEmail"));
        updatedBooking.setGuestPhone(request.getParameter("guestPhone"));
        updatedBooking.setCheckIn(format.parse(checkIn));
        updatedBooking.setCheckOut(format.parse(checkOut));
        updatedBooking.setNumRooms(rooms);
        updatedBooking.setSpecialRequests(request.getParameter("specialRequests"));
        BookingDAO bookingDAO = new BookingDAO();
        bookingDAO.updateBooking(updatedBooking);
        response.sendRedirect("booking/view-booking.jsp?status=edit-success");
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("booking/view-booking.jsp?status=error");
    }
}
}
