# How to Run Hotel Management System in Browser

## Option 1: Using Apache Tomcat (Recommended)

### Step 1: Download and Install Tomcat
1. **Download Tomcat**: https://tomcat.apache.org/download-90.cgi
2. **Extract** to: `C:\tomcat9` (or any location)
3. **Set CATALINA_HOME** environment variable to Tomcat directory

### Step 2: Create WAR File
```bash
cd d:\hotelsystem
jar -cvf hotel-management-system.war *
```

### Step 3: Deploy to Tomcat
1. **Copy WAR file**: `hotel-management-system.war` → `C:\tomcat9\webapps\`
2. **Start Tomcat**: `C:\tomcat9\bin\startup.bat`

### Step 4: Open in Browser
Navigate to: **http://localhost:8080/hotel-management-system/**

---

## Option 2: Using IDE Built-in Server

### For IntelliJ IDEA:
1. **Run → Edit Configurations**
2. **Add → Tomcat Server → Local**
3. **Deployment tab** → Add Artifact → hotel-management-system.war
4. **Apply → OK**
5. **Click Run** (green play button)

### For Eclipse:
1. **Right-click project** → Run As → Run on Server
2. **Choose Tomcat** → Finish
3. **Server starts** automatically

---

## Option 3: Using Maven (If you have Maven)
```bash
cd d:\hotelsystem
mvn tomcat7:run
```
Then open: http://localhost:8080/hotel-management-system/

---

## Default Pages:
- **Dashboard**: http://localhost:8080/hotel-management-system/user/dashboard.jsp
- **Booking Form**: http://localhost:8080/hotel-management-system/booking/book-hotel.jsp
- **All Bookings**: http://localhost:8080/hotel-management-system/booking/bookings.jsp

## Database Setup:
Make sure MySQL is running and the database exists:
1. **Create database**: `hotel_db`
2. **Run**: `database/create_bookings_table.sql`
3. **Update connection** in DAO classes if needed

The system will be fully functional once deployed!
