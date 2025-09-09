<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Course List - E-Learning</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f6f9;
            color: #333;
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
            max-width: 1200px;
            margin: 0 auto;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #0c1b36;
            font-weight: 600;
        }
        .actions {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }
        .actions input {
            padding: 10px 14px;
            border-radius: 6px;
            border: 1px solid #ccc;
            width: 250px;
        }
        .actions a {
            background: #0c1b36;
            color: white;
            padding: 10px 16px;
            border-radius: 6px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }
        .actions a:hover {
            background: #162a4e;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 6px 16px rgba(0,0,0,0.08);
        }
        th, td {
            padding: 14px 16px;
            text-align: center;
            font-size: 14px;
        }
        th {
            background: #0c1b36;
            color: white;
            font-weight: 600;
            font-size: 15px;
        }
        tr:nth-child(even) {
            background: #f9fafb;
        }
        tr:hover {
            background: #eef2ff;
            transition: 0.3s;
        }
        td a {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            color: white;
            text-decoration: none;
        }
        td a.delete {
            background: #dc2626;
        }
        td a.delete:hover {
            background: #991b1b;
        }
        td a.update {
            background: #2563eb;
        }
        td a.update:hover {
            background: #1e3a8a;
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
        <a href="/aboutus">About us</a>
        <a href="/aboutus">Contact us</a>
    </nav>
</header>

<div class="container">
    <h2>Course List</h2>

    <table>
        <tr>
            <th>Course Id</th>
            <th>Course Name</th>
            <th>Duration (months)</th>
            <th>Category</th>
            <th>Trainer Name</th>
            <th>Description</th>
            <th>Delete</th>
            <th>Update</th>
            <th>Add Lecture</th>
        </tr>

        <c:forEach var="course" items="${list}">
            <tr>
                <td>${course.id }</td>
                <td>${course.cName }</td>
                <td>${course.duration}</td>
                <td>${course.category}</td>
                <td>${course.trainer}</td>
                <td>${course.description}</td>
                <td><a href="/deletecourse/${course.id}" class="delete">Delete</a></td>
                <td><a href="/updatecoursepage/${course.id}" class="update">Update</a></td>
                <td><a href="/uploadpage/${course.id}" class="update">Add Video</a></td>
            </tr>
        </c:forEach>
    </table>
</div>

<footer>
    <p>© 2025 E-Learning. All Rights Reserved.</p>
</footer>

</body>
</html>
