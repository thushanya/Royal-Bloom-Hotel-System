<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="dao.BookingDAO, model.Booking, java.util.List" %>

<%
    BookingDAO bookingDAO = new BookingDAO();
    List<Booking> bookings = bookingDAO.getAllBookings();
%>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&family=Great+Vibes&display=swap" rel="stylesheet">


<!DOCTYPE html>
<html>
<head>
    <title>All Bookings - Royal Bloom</title>
    <style>

        /* Basic reset */
     * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-image: url('images/bg4.jpg');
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


        /* Main Container */
        .container {
            max-width: 90%;
            margin: 40px auto;
            background-color: #6b8e88e1;
            padding: 20px;
            border-radius: 10px;
        }

        h2 {
            text-align: center;
            color: #1a0565;
            margin-bottom: 20px;
            font-family: 'Arial', sans-serif;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #100e49e2;
            color: white;
        }

        tr {
            color: #0c0c0c;
        }

        button {
            padding: 5px 10px;
            margin: 2px;
            cursor: pointer;
            border: none;
            border-radius: 5px;
        }

        .edit-btn {
            background-color: #1f6d9d;
            color: white;
        }

        .delete-btn {
            background-color: #f44336;
            color: white;
        }

        .edit-btn:hover {
            background-color: #05365b;
        }

        .delete-btn:hover {
            background-color: #d32f2f;
        }

        /* Back Button */
        .back-button {
            display: inline-block;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-bottom: 15px;
            transition: background-color 0.3s ease;
        }

        .back-button:hover {
            background-color: #0056b3;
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
        <a href="bookHotel.jsp" class="back-button">Back to Booking Page</a>

        <h2>Current Bookings</h2>

        <table>
            <tr>
                <th>ID</th>
                <th>Hotel Name</th>
                <th>Check-In</th>
                <th>Check-Out</th>
                <th>Rooms</th>
                <th>Actions</th>
            </tr>

            <% for (Booking booking : bookings) { %>
            <tr>
                <td><%= booking.getId() %></td>
                <td><%= booking.getHotelName() %></td>
                <td><%= booking.getCheckIn() %></td>
                <td><%= booking.getCheckOut() %></td>
                <td><%= booking.getRooms() %></td>
                <td>
                    <form action="editBooking.jsp" method="post" style="display:inline;">
                        <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
                        <button type="submit" class="edit-btn">Edit</button>
                    </form>
                    <form action="DeleteBookingServlet" method="post" style="display:inline;">
                        <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
                        <button type="submit" class="delete-btn">Delete</button>
                    </form>
                </td>
            </tr>
            
            <% } %>
        </table>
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
