<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Course - E-Learning</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f6f9;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        header {
            background: #0c1b36;
            color: white;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        header h1 {
            margin: 0;
            font-size: 22px;
            font-weight: 600;
        }
        nav a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
            font-weight: 500;
        }
        nav a:hover {
            text-decoration: underline;
        }
        .container {
            flex: 1;
            padding: 40px 20px;
            max-width: 900px;
            margin: 30px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 6px 16px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #0c1b36;
            margin-bottom: 20px;
            font-weight: 600;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }
        th {
            background: #0c1b36;
            color: white;
            font-weight: 600;
        }
        td input[type="text"] {
            width: 90%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        td input[readonly] {
            background: #f0f0f0;
            border: none;
            font-weight: 600;
        }
        .btn-container {
            text-align: center;
            margin-top: 20px;
        }
        .btn-container input[type="submit"] {
            padding: 12px 30px;
            background: #0c1b36;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-container input[type="submit"]:hover {
            background: #162a4e;
        }
        footer {
            background: #0c1b36;
            color: white;
            text-align: center;
            padding: 12px;
            font-size: 14px;
        }
    </style>
</head>
<body>

<header>
    <h1>E-Learning</h1>
    <nav>
        <a href="/">Home</a>
        <a href="/about us">About us</a>
        <a href="/contactus">Contact us</a>
    </nav>
</header>

<div class="container">
    <h2>Update Course</h2>
    <form action="/updatecourse" method="post">
        <table>
            <tr>
                <th>Course Id</th>
                <th>Course Name</th>
                <th>Duration (months)</th>
                <th>Category</th>
                <th>Trainer Name</th>
                <th>Description</th>
            </tr>
            <tr>
                <td>
                    <input type="hidden" name="id" value="${course.id}">
                    <input type="text" value="${course.id}" readonly>
                </td>
                <td><input type="text" name="cName" value="${course.cName}" required></td>
                <td><input type="text" name="duration" value="${course.duration}" required></td>
                <td><input type="text" name="category" value="${course.category}" required></td>
                <td><input type="text" name="trainer" value="${course.trainer}" required></td>
                <td><input type="text" name="description" value="${course.description}" required></td>
            </tr>
        </table>
        <div class="btn-container">
            <input type="submit" value="Update Course">
        </div>
    </form>
</div>

<footer>
    <p>© 2025 E-Learning. All Rights Reserved.</p>
</footer>

</body>
</html>
