<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="dao.BookingDAO, model.Booking" %>

<%
    String idParam = request.getParameter("bookingId");

    int bookingId = Integer.parseInt(idParam);

    BookingDAO bookingDAO = new BookingDAO();
    Booking booking = bookingDAO.getBookingById(bookingId);

%>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&family=Great+Vibes&display=swap" rel="stylesheet">

<!DOCTYPE html>
<html>
<head>
    <title>Edit Booking - Royal Bloom</title>
    <style>
        /* Basic reset */
       * {
       margin: 0;
       padding: 0;
       box-sizing: border-box;
       }

       body {
       font-family: Arial, sans-serif;
       background-image: url('images/bg8.jpg');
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
        /*main*/
        .container {
            max-width: 500px;
            margin: 50px auto;
            background-color: #52756fed;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }
        label, input, select {
            width: 100%;
            margin-bottom: 10px;
            padding: 8px;
        }
        button {
            background-color: #18582f;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background-color: #063704;

        }

        #currentHotel {
            width: 100%;
            padding: 10px;
            margin-bottom: 5px;
            background-color: #f2f2f2;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        #hotelName {
            width: 100%;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            background-color: #f9f9f9;
        }


        /* Footer */
        footer {
            background-color: rgba(6, 81, 76, 0.849);
            color: white;
            margin-top: auto;
            padding: 40px 50px;
        }

        footer .section {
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
            padding: 05px;
            margin-top: 20px;
        }

    </style>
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


    <div class="container">
        <h2>Edit Booking</h2>
        <form action="EditBookingServlet" method="post">
            <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
            
         <label for="hotelName">Hotel Name:</label>
<!-- Display the currently selected hotel name (read-only) -->
<input type="text" id="currentHotel" name="currentHotel" value="<%= booking.getHotelName() %>" readonly />

<!-- Optional Dropdown list to pick a new hotel -->
<select id="hotelName" name="hotelName">
    <option value="" selected>-- Optional. Choose a New Hotel --</option>
    <option value="Royal Bloom - City Center">Royal Bloom - City Center</option>
    <option value="Grand Elegance Hotel">Grand Elegance Hotel</option>
    <option value="Seaside Paradise Resort">Seaside Paradise Resort</option>
    <option value="Mountain View Retreat">Mountain View Retreat</option>
    <option value="Luxury Heights Suites">Luxury Heights Suites</option>
</select>

<!-- Hidden field to pass the hotel name if not changed -->
<input type="hidden" id="finalHotelName" name="finalHotelName" value="<%= booking.getHotelName() %>">

<script>
    const dropdown = document.getElementById('hotelName');
    const hiddenInput = document.getElementById('finalHotelName');

    // Listen for dropdown change
    dropdown.addEventListener('change', function() {
        if (this.value !== "") {
            // Update the hidden field if dropdown is selected
            hiddenInput.value = this.value;
        }
    });

    // Before form submission, if no dropdown is selected, 
    // assign the original hotel name back to the main input
    document.querySelector('form').addEventListener('submit', function() {
        if (dropdown.value === "") {
            dropdown.name = ""; // Avoid sending empty hotelName
            hiddenInput.name = "hotelName"; // Send the original hotel name instead
        }
    });
</script>

            <label>Check-in Date:</label>
            <input type="date" name="checkIn" value="<%= booking.getCheckIn() %>" required />

            <label>Check-out Date:</label>
            <input type="date" name="checkOut" value="<%= booking.getCheckOut() %>" required />

            <label>Number of Rooms:</label>
            <input type="number" name="rooms" value="<%= booking.getRooms() %>" required />
            
            <button type="submit">Update Booking</button>
        </form>
    </div>

    <!-- Footer -->
    <footer>
        <div class="section">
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
