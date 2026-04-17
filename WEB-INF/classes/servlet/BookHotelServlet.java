package servlet;

import dao.BookingDAO;
import model.Booking;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;

public class BookHotelServlet extends HttpServlet {
    private BookingDAO bookingDAO;

    public void init() {
        bookingDAO = new BookingDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieving form data from the JSP page
        String hotelName = request.getParameter("hotelName");
        String roomNumber = request.getParameter("roomNumber");
        String guestName = request.getParameter("guestName");
        String guestEmail = request.getParameter("guestEmail");
        String guestPhone = request.getParameter("guestPhone");
        String checkInStr = request.getParameter("checkIn");
        String checkOutStr = request.getParameter("checkOut");
        int rooms = Integer.parseInt(request.getParameter("rooms"));
        String specialRequests = request.getParameter("specialRequests");

        try {
            // Parsing the date from String to Date format
            SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
            
            // Creating a Booking object with the form data
            Booking booking = new Booking(
                hotelName,
                roomNumber,
                guestName,
                guestEmail,
                guestPhone,
                format.parse(checkInStr),
                format.parse(checkOutStr),
                rooms,
                0.0, // Will be calculated
                specialRequests
            );
            
            // Inserting the booking data into the database
            bookingDAO.addBooking(booking);

            // Redirect with success status
            response.sendRedirect("bookHotel.jsp?status=success");
        } catch (ParseException e) {
            // If there is an issue with date parsing, append error message
            e.printStackTrace();
            response.sendRedirect("bookHotel.jsp?status=error");
        }
    }
}
