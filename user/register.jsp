<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Royal Bloom - User Registration</title>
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
            background-image: url('images/bg4.jpg');
            background-size: cover;
            background-position: center;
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

        /* Form Styling */
        .register-container {
            background-color: rgba(119, 167, 159, 0.868);
            padding: 25px 35px;
            width: 400px;
            border-radius: 10px;
            margin: 60px auto;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #000000;
        }

        label {
            margin-top: 15px;
            display: block;
            color: #090909;
        }

        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        input[type="submit"] {
            width: 100%;
            margin-top: 20px;
            padding: 10px;
            background-color: #007bff;
            border: none;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .error {
            color: red;
            text-align: center;
            margin-top: 10px;
        }

        .terms {
            margin-top: 15px;
            font-size: 12px;
            text-align: center;
            color: #000000;
        }

        .terms a {
            color: #07498f;
            text-decoration: none;
        }

        .terms a:hover {
            text-decoration: underline;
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
            <a href="dashboard.jsp"><i class="fas fa-home"></i> Home</a>
            <a href="#"><i class="fas fa-hotel"></i> Hotels</a>
            <a href="#"><i class="fas fa-box"></i> Packages</a>
            <a href="register.jsp"><i class="fas fa-user-circle"></i> Login / Sign Up</a>
        </nav>
    </header>

    <!-- Registration Form -->
    <div class="register-container">
        <h2>User Registration</h2>
        <form action="RegisterServlet" method="post">
            <label>Full Name:</label>
            <input type="text" name="name" required>

            <label>Email:</label>
            <input type="email" name="email" required>

            <label>Password:</label>
            <input type="password" name="password" required>

            <label>Confirm Password:</label>
            <input type="password" name="confirmPassword" required>

            <input type="submit" value="Register">
        </form>

        <div class="terms">
            By signing in or creating an account, you agree with our 
            <a href="#">Terms & Conditions</a>.
        </div>

        <div class="error">${error}</div>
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
