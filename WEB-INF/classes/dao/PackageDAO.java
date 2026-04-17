package dao;

import model.Package;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PackageDAO {
    private static final String URL = "jdbc:mysql://localhost:3306/hotel_db";
    private static final String USER = "root";
    private static final String PASSWORD = "yourpassword";

    // Database connection method
    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // Create Package
    public boolean createPackage(Package pkg) {
        String sql = "INSERT INTO packages (name, description, price, duration, is_active) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, pkg.getName());
            stmt.setString(2, pkg.getDescription());
            stmt.setDouble(3, pkg.getPrice());
            stmt.setInt(4, pkg.getDuration());
            stmt.setBoolean(5, pkg.getIsActive());
            
            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        pkg.setId(rs.getInt(1));
                        return true;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get All Packages
    public List<Package> getAllPackages() {
        List<Package> packages = new ArrayList<>();
        String sql = "SELECT * FROM packages";
        
        try (Connection conn = getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Package pkg = new Package();
                pkg.setId(rs.getInt("id"));
                pkg.setName(rs.getString("name"));
                pkg.setDescription(rs.getString("description"));
                pkg.setPrice(rs.getDouble("price"));
                pkg.setDuration(rs.getInt("duration"));
                pkg.setIsActive(rs.getBoolean("is_active"));
                packages.add(pkg);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return packages;
    }

    // Get Package by ID
    public Package getPackageById(int id) {
        String sql = "SELECT * FROM packages WHERE id = ?";
        Package pkg = null;
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    pkg = new Package();
                    pkg.setId(rs.getInt("id"));
                    pkg.setName(rs.getString("name"));
                    pkg.setDescription(rs.getString("description"));
                    pkg.setPrice(rs.getDouble("price"));
                    pkg.setDuration(rs.getInt("duration"));
                    pkg.setIsActive(rs.getBoolean("is_active"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return pkg;
    }

    // Update Package
    public boolean updatePackage(Package pkg) {
        String sql = "UPDATE packages SET name = ?, description = ?, price = ?, duration = ?, is_active = ? WHERE id = ?";
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, pkg.getName());
            stmt.setString(2, pkg.getDescription());
            stmt.setDouble(3, pkg.getPrice());
            stmt.setInt(4, pkg.getDuration());
            stmt.setBoolean(5, pkg.getIsActive());
            stmt.setInt(6, pkg.getId());
            
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Delete Package
    public boolean deletePackage(int id) {
        String sql = "DELETE FROM packages WHERE id = ?";
        
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
