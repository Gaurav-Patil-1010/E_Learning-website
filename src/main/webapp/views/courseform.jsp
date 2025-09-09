<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Course Registration - E-Learning</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: #f9f9f9;
        }
        header {
            background: #0c1b36;
            padding: 15px 40px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        header h1 {
            margin: 0;
            font-size: 22px;
        }
        nav a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
        }
        .container {
            max-width: 700px;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        h2 {
            margin-top: 0;
            background: #0c1b36;
            color: white;
            padding: 10px;
            border-radius: 5px 5px 0 0;
        }
        .message {
            background: #e0f8e9;
            border: 1px solid #34c759;
            padding: 10px;
            margin: 15px 0;
            border-radius: 5px;
            color: #1c6b2e;
            font-weight: bold;
        }
        form label {
            display: block;
            margin: 12px 0 5px;
            font-weight: 600;
        }
        form input[type="text"],
        form input[type="number"],
        form textarea,
        form select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        form textarea {
            resize: vertical;
            min-height: 80px;
        }
        form button {
            margin-top: 20px;
            padding: 12px 20px;
            background: #0c1b36;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        form button:hover {
            background: #162a4e;
        }
    </style>
</head>
<body>

<header>
    <h1>E-Learning</h1>
    <nav>
        <a href="/">Home</a>
        <a href="/aboutus">AboutUs</a>
        <a href="/contactus">ContactUs</a>
    </nav>
</header>

<div class="container">
    <h2>Course Registration</h2>

    <!-- Success Message -->
    <c:if test="${flag.equals('false') }">
        <div class="message">
            Course Added Successfully!!!
        </div>
    </c:if>

    <form action="/addcourse" method="post">
        <label for="cName">Course Name</label>
        <input type="text" id="cName" name="cName" required>

        <label for="cDesc">Description</label>
        <textarea id="cDesc" name="description" required></textarea>

        <label for="cDuration">Duration (in months)</label>
        <input type="number" id="cDuration" name="duration" required>

        <label for="cCategory">Category</label>
        <select id="cCategory" name="category" required>
            <option value="">-- Select Category --</option>
            <option value="Programming">Programming</option>
            <option value="Data Science">Data Science</option>
            <option value="Business">Business</option>
            <option value="Design">Design</option>
            <option value="Other">Other</option>
        </select>

        <label for="cInstructor">Trainer</label>
        <input type="text" id="trainer" name="trainer" required>

        <button type="submit">Add Course</button>
    </form>
</div>

</body>
</html>
