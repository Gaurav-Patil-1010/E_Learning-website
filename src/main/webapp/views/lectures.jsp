<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Lectures - E-Learning</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 0;
        background: linear-gradient(to right, #eef2f3, #dfe9f3);
        color: #333;
    }

    /* Header */
    header {
        background: #0c1b36;
        color: white;
        padding: 20px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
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

    /* Page title */
    h1.page-title {
        text-align: center;
        margin: 40px 0 20px;
        color: #0c1b36;
        font-size: 28px;
    }

    /* Table styling */
    table {
        width: 95%;
        margin: 0 auto 50px;
        border-collapse: collapse;
        box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        border-radius: 12px;
        overflow: hidden;
        background: white;
    }
    th, td {
        padding: 15px 20px;
        text-align: left;
    }
    th {
        background: #0c1b36;
        color: white;
        font-weight: 600;
    }
    tr:nth-child(even) {
        background: #f9f9f9;
    }
    tr:hover {
        background: #e0e0e0;
    }

    /* Video styling */
    td video {
        width: 200px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.2);
    }

    /* Button */
    a.button {
        display: inline-block;
        padding: 8px 16px;
        background: #0c1b36;
        color: white;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 500;
        transition: all 0.3s;
    }
    a.button:hover {
        background: #dc2626;
        transform: translateY(-2px);
    }

    /* Footer */
    footer {
        background: #0c1b36;
        color: white;
        text-align: center;
        padding: 20px;
        font-size: 14px;
        margin-top: auto;
        box-shadow: 0 -4px 10px rgba(0,0,0,0.2);
    }

    /* Responsive */
    @media (max-width: 768px) {
        th, td {
            padding: 12px 10px;
        }
        header, nav a {
            font-size: 14px;
        }
        h1.page-title {
            font-size: 24px;
        }
        td video {
            width: 90%;
        }
    }
</style>
</head>
<body>

<header>
    <h1>E-Learning</h1>
    <nav>
        <a href="/"><i class="fa-solid fa-house"></i> Home</a>
        <a href="/courselistforstudent"><i class="fa-solid fa-book"></i> Courses</a>
    </nav>
</header>

<h1 class="page-title">🎬 Lecture List</h1>

<table>
    <thead>
        <tr>
            <th>Lecture Id</th>
            <th>Course Id</th>
            <th>Course Name</th>
            <th>Lecture Name</th>
            <th>Video</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="lecture" items="${list}">
            <tr>
                <td>${lecture.id}</td>
                <td>${lecture.course.id}</td>
                <td>${lecture.course.cName}</td>
                <td>${lecture.videoName}</td>
                <td>
                    <video controls>
                        <source src="/play/${lecture.id}" type="video/mp4">
                    </video>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<footer>
    <p>© 2025 E-Learning. All Rights Reserved. Crafted with ❤️</p>
</footer>

</body>
</html>
