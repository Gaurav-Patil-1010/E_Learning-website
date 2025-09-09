<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Us - E-Learning</title>
    <link rel="stylesheet" href="<c:url value='/css/style.css'/>">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }

        header {
            background-color: #0a1d3f;
            color: white;
            padding: 15px 30px;
        }

        header .header-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }

        header h2 {
            margin: 0;
        }

        header nav {
            display: flex;
            gap: 20px;
        }

        header nav a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.3s;
        }

        header nav a:hover {
            color: #ffcc00;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            display: flex;
            gap: 40px;
            flex-wrap: wrap;
        }

        .contact-form, .contact-info {
            flex: 1 1 400px;
        }

        h1 {
            color: #0a1d3f;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        textarea {
            height: 150px;
            resize: vertical;
        }

        button {
            background-color: #0a1d3f;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background-color: #ffcc00;
            color: #0a1d3f;
        }

        .contact-info h3 {
            margin-top: 0;
        }

        footer {
            text-align: center;
            padding: 20px;
            background-color: #0a1d3f;
            color: white;
            margin-top: 40px;
        }

        @media(max-width: 768px) {
            .container {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
<header>
    <div class="header-container">
        <h2>E-Learning</h2>
        <nav>
            <a href="/">Home</a>
            <a href="/aboutus">About Us</a>
        </nav>
    </div>
</header>

<div class="container">
    <!-- Contact Form -->
    <div class="contact-form">
        <h1>Contact Us</h1>
        <form action="/addcontact" method="post">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="fullName" placeholder="Enter your name" required>

            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" placeholder="Enter your email" required>

            <label for="message">Message</label>
            <textarea id="message" name="msg" placeholder="Enter your message" required></textarea>

            <button type="submit">Submit</button>
            
        </form>
        
         <c:if test="${flag != null}">
    <h2 style="color: green">Request submited sucessfully..!!!!</h2>
</c:if>


    </div>

    <!-- Contact Info -->
    <div class="contact-info">
        <h3>Our Office</h3>
        <p>E-Learning Inc.</p>
        <p>123 Knowledge Street, Suite 100</p>
        <p>Education City, ED 56789</p>
        <p>Phone: +91 9876543210</p>
        <p>Email: support@elearning.com</p>
    </div>
</div>

<footer>
    &copy; 2025 E-Learning. All Rights Reserved.
</footer>
</body>
</html>
