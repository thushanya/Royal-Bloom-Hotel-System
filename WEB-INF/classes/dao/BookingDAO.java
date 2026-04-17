package dao;

import model.Booking;
import util.DBUtil;
import java.sql.*;
import java.util.*;
import java.util.Date;

public class BookingDAO {
    public boolean addBooking(Booking booking) {
        String query = "INSERT INTO bookings (hotel_name, room_number, guest_name, guest_email, " +
                     "guest_phone, check_in, check_out, num_rooms, total_amount, status, special_requests) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            
            ps.setString(1, booking.getHotelName());
            ps.setString(2, booking.getRoomNumber());
            ps.setString(3, booking.getGuestName());
            ps.setString(4, booking.getGuestEmail());
            ps.setString(5, booking.getGuestPhone());
            ps.setDate(6, new java.sql.Date(booking.getCheckIn().getTime()));
            ps.setDate(7, new java.sql.Date(booking.getCheckOut().getTime()));
            ps.setInt(8, booking.getNumRooms());
            ps.setDouble(9, booking.getTotalAmount());
            ps.setString(10, booking.getStatus());
            ps.setString(11, booking.getSpecialRequests());
            
            int affectedRows = ps.executeUpdate();
            
            if (affectedRows == 0) {
                throw new SQLException("Creating booking failed, no rows affected.");
            }
            
            try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    booking.setId(generatedKeys.getInt(1));
                    return true;
                } else {
                    throw new SQLException("Creating booking failed, no ID obtained.");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String query = "SELECT * FROM bookings ORDER BY created_at DESC";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                bookings.add(extractBookingFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    public List<Booking> getBookingsByGuestEmail(String email) {
        List<Booking> bookings = new ArrayList<>();
        String query = "SELECT * FROM bookings WHERE guest_email = ? ORDER BY created_at DESC";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    bookings.add(extractBookingFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    public List<Booking> getBookingsByDateRange(Date startDate, Date endDate) {
        List<Booking> bookings = new ArrayList<>();
        String query = "SELECT * FROM bookings WHERE check_in <= ? AND check_out >= ? ORDER BY check_in";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setDate(1, new java.sql.Date(endDate.getTime()));
            ps.setDate(2, new java.sql.Date(startDate.getTime()));
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    bookings.add(extractBookingFromResultSet(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public boolean cancelBooking(int id) {
        String query = "UPDATE bookings SET status = 'cancelled', updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setInt(1, id);
            int affectedRows = ps.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteBooking(int id) {
        String query = "DELETE FROM bookings WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setInt(1, id);
            int affectedRows = ps.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Booking getBookingById(int id) {
        String query = "SELECT * FROM bookings WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setInt(1, id);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractBookingFromResultSet(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean isRoomAvailable(String roomNumber, Date checkIn, Date checkOut, Integer excludeBookingId) {
        String query = "SELECT COUNT(*) FROM bookings WHERE room_number = ? AND " +
                     "((check_in <= ? AND check_out >= ?) OR " +
                     "(check_in >= ? AND check_in <= ?) OR " +
                     "(check_out >= ? AND check_out <= ?)) " +
                     "AND status != 'cancelled'";
        
        if (excludeBookingId != null) {
            query += " AND id != " + excludeBookingId;
        }
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, roomNumber);
            ps.setDate(2, new java.sql.Date(checkOut.getTime()));
            ps.setDate(3, new java.sql.Date(checkIn.getTime()));
            ps.setDate(4, new java.sql.Date(checkIn.getTime()));
            ps.setDate(5, new java.sql.Date(checkOut.getTime()));
            ps.setDate(6, new java.sql.Date(checkIn.getTime()));
            ps.setDate(7, new java.sql.Date(checkOut.getTime()));
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) == 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateBooking(Booking booking) {
        String query = "UPDATE bookings SET hotel_name = ?, room_number = ?, guest_name = ?, " +
                     "guest_email = ?, guest_phone = ?, check_in = ?, check_out = ?, " +
                     "num_rooms = ?, total_amount = ?, status = ?, special_requests = ?, " +
                     "updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection con = DBUtil.getConnection(); 
             PreparedStatement ps = con.prepareStatement(query)) {
            
            ps.setString(1, booking.getHotelName());
            ps.setString(2, booking.getRoomNumber());
            ps.setString(3, booking.getGuestName());
            ps.setString(4, booking.getGuestEmail());
            ps.setString(5, booking.getGuestPhone());
            ps.setDate(6, new java.sql.Date(booking.getCheckIn().getTime()));
            ps.setDate(7, new java.sql.Date(booking.getCheckOut().getTime()));
            ps.setInt(8, booking.getNumRooms());
            ps.setDouble(9, booking.getTotalAmount());
            ps.setString(10, booking.getStatus());
            ps.setString(11, booking.getSpecialRequests());
            ps.setInt(12, booking.getId());
            
            int affectedRows = ps.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Booking extractBookingFromResultSet(ResultSet rs) throws SQLException {
        Booking booking = new Booking();
        booking.setId(rs.getInt("id"));
        booking.setHotelName(rs.getString("hotel_name"));
        booking.setRoomNumber(rs.getString("room_number"));
        booking.setGuestName(rs.getString("guest_name"));
        booking.setGuestEmail(rs.getString("guest_email"));
        booking.setGuestPhone(rs.getString("guest_phone"));
        booking.setCheckIn(rs.getDate("check_in"));
        booking.setCheckOut(rs.getDate("check_out"));
        booking.setNumRooms(rs.getInt("num_rooms"));
        booking.setTotalAmount(rs.getDouble("total_amount"));
        booking.setStatus(rs.getString("status"));
        booking.setSpecialRequests(rs.getString("special_requests"));
        booking.setCreatedAt(rs.getTimestamp("created_at"));
        booking.setUpdatedAt(rs.getTimestamp("updated_at"));
        return booking;
    }

}
