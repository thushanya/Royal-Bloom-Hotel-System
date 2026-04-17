<%@ page language="java" contentType="text/html; charset=UTF-8" %>


<link rel="stylesheet" href="styles.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&family=Great+Vibes&display=swap" rel="stylesheet">

<!DOCTYPE html>
<html>
<head>
    <title>Book a Hotel - Royal Bloom</title>
    <style>
        /* Basic reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-image: url('images/bg2.jpg');
            background-size: cover;
            background-position: center;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Header */
        header {
            background-color: rgba(6, 81, 76, 0.849);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header .logo {
            font-size: 38px;
            font-family: 'Great Vibes', cursive;
            color: #d4af37;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.4);
            letter-spacing: 1px;
        }

        header nav a {
            color: white;
            margin-left: 15px;
            text-decoration: none;
            font-size: 16px;
        }

        header nav a:hover {
            text-decoration: underline;
        }

        /*booking*/ 
        .booking-container {
            max-width: 600px;
            margin: 60px auto;
            background-color: rgba(72, 105, 105, 0.46);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            font-family: 'Cinzel Decorative', serif;
        }

        label {
            margin-top: 15px;
            display: block;
            color: #333333;
        }

        select, input[type="date"], input[type="number"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            width: 100%;
            margin-top: 20px;
            padding: 15px;
            background-color: #287e2b;
            border: none;
            color: white;
            border-radius: 8px;
            cursor: pointer;
            font-size: 18px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #0a4c19;
        }

        .view-button {
            margin-top: 20px;
            background-color: #2a3769;
            transition: background-color 0.3s ease;
        }

        .view-button:hover {
            background-color: #1c2358;
        }

        .alert {
            margin-bottom: 15px;
            padding: 15px;
            border-radius: 5px;
            background-color: #d4edda;
            color: #155724;
            font-size: 16px;
        }

        /* Footer */
        footer {
            background-color: rgba(6, 81, 76, 0.849);
            color: white;
            margin-top: auto;
            padding: 40px 50px;
        }

        footer .container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
        }

        footer h3 {
            margin-bottom: 15px;
        }

        footer ul {
            list-style: none;
            padding: 0;
        }

        footer ul li {
            margin-bottom: 10px;
        }

        footer ul li a {
            color: #cccccc;
            text-decoration: none;
        }

        footer ul li a:hover {
            text-decoration: underline;
            color: white;
        }

        footer .social-icons i {
            font-size: 24px;
            margin-right: 10px;
            color: #cccccc;
        }

        footer .social-icons i:hover {
            color: white;
        }

        footer .bottom-bar {
            background-color: rgba(6, 81, 76, 0.849);
            text-align: center;
            padding: 15px;
            margin-top: 20px;
        }

    </style>
    <script>
        function showSuccessMessage() {
            const alertBox = document.createElement("div");
            alertBox.className = "alert";
            alertBox.textContent = "Booking Successful! Continue Booking.";
            document.querySelector(".booking-container").prepend(alertBox);

            // Show the "View All Bookings" button
            document.getElementById("viewBookings").style.display = "block";

            // Remove the message after 5 seconds
            setTimeout(() => {
                alertBox.remove();
            }, 5000);
        }

        // Display message if URL contains 'status=success'
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get('status') === 'success') {
                showSuccessMessage();
            }
        }
    </script>
</head>
<body>

    <!-- Header -->
    <header>
        <div class="logo">Royal Bloom</div>
        <nav>
            <a href="dashboard.jsp"><i class="fas fa-home"></i> Home</a>
            <a href="#"><i class="fas fa-hotel"></i> Hotels</a>
            <a href="#"><i class="fas fa-box"></i> Packages</a>
            <a href="register.jsp"><i class="fas fa-user-circle"></i> Login / Sign Up</a>
        </nav>
    </header>

    <!-- Booking Form -->
    <div class="booking-container">
        <h2>Book Your Hotel</h2>
        <form action="BookHotelServlet" method="post">
            <label for="hotelName">Hotel Name:</label>
            <select id="hotelName" name="hotelName" required>
                <option value="" disabled selected>Select a Hotel</option>
                <option value="Royal Bloom - City Center">Royal Bloom - City Center</option>
                <option value="Grand Elegance Hotel">Grand Elegance Hotel</option>
                <option value="Seaside Paradise Resort">Seaside Paradise Resort</option>
                <option value="Mountain View Retreat">Mountain View Retreat</option>
                <option value="Luxury Heights Suites">Luxury Heights Suites</option>
            </select>

            <label for="checkIn">Check-in Date:</label>
            <input type="date" id="checkIn" name="checkIn" required><br><br>
        
            <label for="checkOut">Check-out Date:</label>
            <input type="date" id="checkOut" name="checkOut" required><br><br>
        
            <label for="rooms">Number of Rooms:</label>
            <input type="number" id="rooms" name="rooms" min="1" required><br><br>
        
            <button type="submit">Book Now</button>
        </form>

        <!-- View All Bookings Button (Hidden initially) -->
        <form action="../booking/view-booking.jsp" method="get">
            <button id="viewBookings" class="view-button" style="display:none;">View All Bookings</button>
        </form>
    </div>

     <!-- Footer -->
     <footer>
        <div class="container">
            <div>
                <h3>Royal Bloom</h3>
                <p>Discover luxury and comfort with Royal Bloom. Book your stay with us and experience the finest hospitality.</p>
            </div>

            <div>
                <h3>Quick Links</h3>
                <ul>
                    <li><a href="#"><i class="fas fa-info-circle"></i> About Us</a></li>
                    <li><a href="#"><i class="fas fa-phone-alt"></i> Contact Us</a></li>
                    <li><a href="#"><i class="fas fa-file-contract"></i> Terms & Conditions</a></li>
                    <li><a href="#"><i class="fas fa-user-shield"></i> Privacy Policy</a></li>
                </ul>
            </div>

            <div>
                <h3>Popular Cities</h3>
                <ul>
                    <li><a href="#"><i class="fas fa-city"></i> Nuwara Eliya</a></li>
                    <li><a href="#"><i class="fas fa-city"></i> Kandy</a></li>
                    <li><a href="#"><i class="fas fa-city"></i> Ella</a></li>
                    <li><a href="#"><i class="fas fa-city"></i> Hikkaduwa</a></li>
                </ul>
            </div>
        </div>

        <div class="bottom-bar">
            <p>© 2025 Royal Bloom. All rights reserved.</p>
            <p>Web Design & Development by Royal Bloom Team</p>
        </div>
    </footer>

</body>
</html>
