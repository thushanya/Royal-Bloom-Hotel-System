# Fix 404 Error - Deploy Files to Tomcat

## Problem: JSP files not found (404 error)

## Solution: Copy files to Tomcat webapps directory

### Step 1: Stop Tomcat
Stop your Tomcat server first.

### Step 2: Copy Files Manually
Copy the ENTIRE hotelsystem folder to Tomcat webapps:

```
Source: d:\hotelsystem\
Target: C:\Program Files\Apache Software Foundation\Tomcat 8.5\webapps\hotelsystem\
```

### Step 3: Verify Structure
The target should look like:
```
C:\Program Files\Apache Software Foundation\Tomcat 8.5\webapps\hotelsystem\
  |- user/
     |- dashboard_test.jsp
     |- dashboard_simple.jsp
     |- dashboard.jsp
     |- bookHotel.jsp
  |- booking/
     |- book-hotel.jsp
     |- bookings.jsp
  |- WEB-INF/
     |- web.xml
     |- lib/
        |- servlet-api.jar
        |- mysql-connector-java.jar
     |- classes/
        |- servlet/
        |- dao/
        |- model/
```

### Step 4: Start Tomcat
Run: `C:\Program Files\Apache Software Foundation\Tomcat 8.5\bin\startup.bat`

### Step 5: Test URLs
- Simple test: http://localhost:8080/hotelsystem/user/dashboard_test.jsp
- Simple dashboard: http://localhost:8080/hotelsystem/user/dashboard_simple.jsp
- Booking page: http://localhost:8080/hotelsystem/booking/book-hotel.jsp

### Alternative: Create WAR File
```bash
cd d:\hotelsystem
jar -cvf hotelsystem.war *
# Copy hotelsystem.war to Tomcat webapps folder
# Restart Tomcat
```

The 404 error means Tomcat can't find your files - they need to be in the webapps directory!
