<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="model.User" %>
<%
    // Check if user is logged in
    User user = (User) session.getAttribute("user");
    boolean isLoggedIn = (user != null);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Royal Bloom - Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&family=Great+Vibes&display=swap" rel="stylesheet">
    <style>
        /* Basic reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-image: url('../images/bg1.jpg');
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

        /* Dashboard Main Content */
        .dashboard {
            max-width: 800px;
            margin: 100px auto;
            background-color: rgba(111, 147, 139, 0.79);
            padding: 40px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .dashboard h1 {
            font-family: 'Cinzel Decorative', serif;
            font-size: 36px;
            color: #060606;
            margin-bottom: 20px;
        }

        .dashboard p {
            font-size: 18px;
            color: #000000;
            margin-bottom: 30px;
        }

        .btn-book {
            background-color: #0c0339;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 18px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .btn-book:hover {
            background-color: #1f0736;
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
</head>
<body>

    <!-- Header -->
    <header>
        <div class="logo">Royal Bloom</div>
        <nav>
            <a href="#"><i class="fas fa-home"></i> Home</a>
            <a href="#"><i class="fas fa-hotel"></i> Hotels</a>
            <a href="#"><i class="fas fa-box"></i> Packages</a>
            <% if (!isLoggedIn) { %>
                <a href="login.jsp?from=dashboard.jsp"><i class="fas fa-user-circle"></i> Login</a>
            <% } else { %>
                <span style="margin-left: 15px;"><i class="fas fa-user"></i> Welcome, <%= user.getName() %></span>
            <% } %>
        </nav>
    </header>

    <!-- Dashboard Content -->
    <div class="dashboard">
        <h1>Welcome to Royal Bloom</h1>
        <p>
            Discover the finest luxury hotels at unbeatable prices. Enjoy world-class service, stunning locations, and exclusive deals.
            Your perfect stay awaits you at Royal Bloom.
        </p>
        <form action="../booking/book-hotel.jsp">
            <button type="submit" class="btn-book">Book Hotels Now</button>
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
