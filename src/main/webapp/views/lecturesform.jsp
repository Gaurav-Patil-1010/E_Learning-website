<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Upload Lecture - E-Learning</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #eef2f3, #dfe9f3);
        }
        header {
            background: #0c1b36;
            padding: 18px 40px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        header h1 {
            margin: 0;
            font-size: 24px;
        }
        nav a {
            color: white;
            margin-left: 25px;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        nav a:hover {
            color: #ffc107;
        }
        .container {
            max-width: 600px;
            margin: 60px auto;
            background: white;
            padding: 30px 35px;
            border-radius: 15px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.15);
            animation: fadeIn 0.8s ease-in-out;
        }
        h2 {
            margin-top: 0;
            background: #0c1b36;
            color: white;
            padding: 14px;
            border-radius: 10px;
            text-align: center;
            font-size: 20px;
            margin-bottom: 25px;
        }
        form label {
            display: block;
            margin: 12px 0 6px;
            font-weight: 600;
            color: #333;
        }
        form input[type="text"],
        form input[type="file"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 10px;
            font-size: 15px;
            margin-bottom: 18px;
            transition: border 0.3s, box-shadow 0.3s;
        }
        form input[type="text"]:focus,
        form input[type="file"]:focus {
            border-color: #0c1b36;
            box-shadow: 0 0 6px rgba(12,27,54,0.3);
            outline: none;
        }
        form button {
            width: 100%;
            padding: 14px;
            background: #0c1b36;
            color: white;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: background 0.3s, transform 0.2s;
        }
        form button:hover {
            background: #162a4e;
            transform: translateY(-2px);
        }
        /* Messages */
        .message {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 8px;
            font-weight: 600;
            text-align: center;
        }
        .success {
            background: #d4edda;
            border: 1px solid #28a745;
            color: #155724;
        }
        .error {
            background: #f8d7da;
            border: 1px solid #dc3545;
            color: #721c24;
        }
        footer {
            background: #0c1b36;
            color: white;
            text-align: center;
            padding: 14px;
            font-size: 14px;
            margin-top: 60px;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<header>
    <h1>E-Learning</h1>
    <nav>
        <a href="/">Home</a>
        <a href="/aboutus">About us</a>
    </nav>
</header>

<div class="container">

    <!-- Success message -->
    <c:if test="${flag eq 'true'}">
        <div class="message success">
            ✅ Lecture uploaded successfully!
        </div>
    </c:if>

    <!-- Error message -->
    <c:if test="${flag eq 'false'}">
        <div class="message error">
            ⚠ Failed to upload lecture. Try again!
        </div>
    </c:if>

    <h2>🎥 Upload New Lecture</h2>

    <form action="/uploadlecture" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${courseId}" >

        <label for="name">Lecture Name</label>
        <input type="text" id="name" name="lectureName" placeholder="Enter lecture title" required>

        <label for="file">Upload Video</label>
        <input type="file" id="file" name="videoFile" accept="video/*" required>

        <button type="submit">⬆ Upload Lecture</button>
    </form>
</div>

<footer>
    <p>© 2025 E-Learning. All Rights Reserved.</p>
</footer>

</body>
</html>
