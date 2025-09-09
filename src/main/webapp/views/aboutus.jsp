<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us - E-Learning</title>
    <link rel="stylesheet" href="<c:url value='/css/style.css'/>">
    <style>
        /* Global Styles */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }

        /* Header */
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

        /* Container */
        .container {
            max-width: 900px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }

        h1 {
            color: #0a1d3f;
        }

        p {
            line-height: 1.6;
            margin-bottom: 15px;
        }

        /* Footer */
        footer {
            text-align: center;
            padding: 20px;
            background-color: #0a1d3f;
            color: white;
            margin-top: 40px;
        }

        /* Responsive */
        @media(max-width: 600px) {
            header .header-container {
                flex-direction: column;
                align-items: flex-start;
            }

            header nav {
                margin-top: 10px;
                flex-direction: column;
                width: 100%;
            }

            header nav a {
                margin: 5px 0;
            }

            .container {
                margin: 20px;
                padding: 20px;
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
            <a href="/contactus">Contact Us</a>
        </nav>
    </div>
</header>

<div class="container">
    <h1>About Us</h1>
    <p>Welcome to E-Learning, your premier online platform for interactive and engaging education. We strive to provide high-quality learning experiences for students and professionals alike, allowing you to learn at your own pace from anywhere in the world.</p>
    
    <p>Our mission is to make education accessible, affordable, and enjoyable. We offer a wide range of courses, from foundational topics to advanced specializations, taught by experienced instructors who are passionate about sharing their knowledge.</p>
    
    <p>At E-Learning, we use modern technology to create immersive learning environments. With features like video lectures, quizzes, assignments, and discussion forums, students can interact, practice, and gain real-world skills that are relevant and in-demand.</p>
    
    <p>We believe learning is a lifelong journey. That’s why we continuously update our courses to align with the latest industry trends and academic standards. Whether you’re looking to enhance your career, learn a new skill, or explore a new hobby, E-Learning is here to guide you every step of the way.</p>
    
    <p>Our team is dedicated to supporting every learner. From responsive customer service to detailed course guidance, we ensure that your educational journey is smooth, rewarding, and inspiring. Join us and unlock your potential with E-Learning.</p>
</div>

<footer>
    &copy; 2025 E-Learning. All Rights Reserved.
</footer>
</body>
</html>
