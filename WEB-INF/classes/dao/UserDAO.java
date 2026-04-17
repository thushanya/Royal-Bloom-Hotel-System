package dao;

import java.sql.*;
import model.User;

public class UserDAO {
    public static boolean insertUser(User user) {
        boolean result = false;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/hotel_db", "root", "yourpassword");

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users (name, email, password) VALUES (?, ?, ?)");
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());

            result = ps.executeUpdate() > 0;
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
