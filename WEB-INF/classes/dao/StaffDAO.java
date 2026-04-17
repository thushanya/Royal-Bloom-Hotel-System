package dao;

import model.Staff;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StaffDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/hotel_db";
    private static final String USER = "root";
    private static final String PASSWORD = "yourpassword";

    // Database connection method
    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // Create Staff
    public boolean createStaff(Staff staff) {
        String sql = "INSERT INTO staff (first_name, last_name, email, phone, address, position, salary, hire_date, is_active) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, staff.getFirstName());
            stmt.setString(2, staff.getLastName());
            stmt.setString(3, staff.getEmail());
            stmt.setString(4, staff.getPhone());
            stmt.setString(5, staff.getAddress());
            stmt.setString(6, staff.getPosition());
            stmt.setDouble(7, staff.getSalary());
            stmt.setDate(8, new java.sql.Date(staff.getHireDate().getTime()));
            stmt.setBoolean(9, staff.getIsActive());
            
            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        staff.setId(rs.getInt(1));
                        return true;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get All Staff
    public List<Staff> getAllStaff() {
        List<Staff> staffList = new ArrayList<>();
        String sql = "SELECT * FROM staff ORDER BY last_name, first_name";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Staff staff = extractStaffFromResultSet(rs);
                staffList.add(staff);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staffList;
    }

    // Get Staff by ID
    public Staff getStaffById(int id) {
        String sql = "SELECT * FROM staff WHERE id = ?";
        Staff staff = null;
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    staff = extractStaffFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staff;
    }

    // Update Staff
    public boolean updateStaff(Staff staff) {
        String sql = "UPDATE staff SET first_name=?, last_name=?, email=?, phone=?, address=?, " +
                    "position=?, salary=?, hire_date=?, is_active=? WHERE id=?";
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, staff.getFirstName());
            stmt.setString(2, staff.getLastName());
            stmt.setString(3, staff.getEmail());
            stmt.setString(4, staff.getPhone());
            stmt.setString(5, staff.getAddress());
            stmt.setString(6, staff.getPosition());
            stmt.setDouble(7, staff.getSalary());
            stmt.setDate(8, new java.sql.Date(staff.getHireDate().getTime()));
            stmt.setBoolean(9, staff.getIsActive());
            stmt.setInt(10, staff.getId());
            
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Delete Staff
    public boolean deleteStaff(int id) {
        String sql = "DELETE FROM staff WHERE id = ?";
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Helper method to extract Staff object from ResultSet
    private Staff extractStaffFromResultSet(ResultSet rs) throws SQLException {
        Staff staff = new Staff();
        staff.setId(rs.getInt("id"));
        staff.setFirstName(rs.getString("first_name"));
        staff.setLastName(rs.getString("last_name"));
        staff.setEmail(rs.getString("email"));
        staff.setPhone(rs.getString("phone"));
        staff.setAddress(rs.getString("address"));
        staff.setPosition(rs.getString("position"));
        staff.setSalary(rs.getDouble("salary"));
        staff.setHireDate(rs.getDate("hire_date"));
        staff.setIsActive(rs.getBoolean("is_active"));
        return staff;
    }
}
