# Deploy to Tomcat - Fix 404 Error

## Method 1: Manual Copy (Recommended)

### Step 1: Close Tomcat
Stop Tomcat server first.

### Step 2: Copy Files Manually
1. **Navigate to**: `C:\Program Files\Apache Software Foundation\Tomcat 8.5\webapps\`
2. **Create folder**: `hotelsystem`
3. **Copy ALL files** from `d:\hotelsystem\` to this new folder

### Step 3: Start Tomcat
Run: `C:\Program Files\Apache Software Foundation\Tomcat 8.5\bin\startup.bat`

### Step 4: Access Application
URL: **http://localhost:8080/hotelsystem/**

---

## Method 2: WAR File Deployment

### Step 1: Create WAR
```bash
cd d:\hotelsystem
jar -cvf hotelsystem.war *
```

### Step 2: Deploy WAR
Copy `hotelsystem.war` to:
`C:\Program Files\Apache Software Foundation\Tomcat 8.5\webapps\`

### Step 3: Restart Tomcat
Tomcat will auto-deploy WAR file.

---

## URL Structure:
- **Dashboard**: http://localhost:8080/hotelsystem/user/dashboard.jsp
- **Booking**: http://localhost:8080/hotelsystem/booking/book-hotel.jsp
- **All Bookings**: http://localhost:8080/hotelsystem/booking/bookings.jsp

## Troubleshooting:
- **404 Error**: Application not deployed correctly
- **403 Error**: Permission issues
- **500 Error**: Java compilation or database issues
