<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Royal Bloom - Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body { font-family: Arial; background: #f5f5f5; margin: 0; }
        .header { background: #06514c; color: white; padding: 20px; text-align: center; }
        .content { max-width: 800px; margin: 50px auto; background: white; padding: 40px; border-radius: 10px; }
        .btn { background: #0c0339; color: white; padding: 15px 30px; border: none; border-radius: 5px; cursor: pointer; }
        .btn:hover { background: #1f0736; }
    </style>
</head>
<body>
    <div class="header">
        <h1>Welcome to Royal Bloom</h1>
        <p>Luxury Hotels at Your Service</p>
    </div>
    
    <div class="content">
        <h2>Hotel Booking Dashboard</h2>
        <p>Book your perfect stay with Royal Bloom Hotels.</p>
        
        <div style="margin: 30px 0;">
            <a href="../booking/book-hotel.jsp">
                <button class="btn">Book Hotel Now</button>
            </a>
        </div>
        
        <div style="margin: 20px 0;">
            <a href="../booking/bookings.jsp">View All Bookings</a> | 
            <a href="../room/">Manage Rooms</a> | 
            <a href="../staff/">Manage Staff</a>
        </div>
    </div>
</body>
</html>
