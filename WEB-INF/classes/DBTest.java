import util.DBUtil;
import java.sql.Connection;

public class DBTest {
    public static void main(String[] args) {
        try {
            Connection conn = DBUtil.getConnection();
            if (conn != null) {
                System.out.println("Database Connection Successful");
            } else {
                System.out.println("Database Connection Failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
