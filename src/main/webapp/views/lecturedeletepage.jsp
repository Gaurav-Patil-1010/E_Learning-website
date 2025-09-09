<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Lecture List - E-Learning</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #f4f6f9;
        margin: 0;
        padding: 0;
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
        max-width: 1200px;
        margin: 40px auto;
        padding: 0 20px;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #0c1b36;
        font-weight: 600;
    }

    .search-bar {
        margin-bottom: 15px;
        display: flex;
        justify-content: flex-end;
    }

    .search-bar input {
        padding: 10px 14px;
        border-radius: 6px;
        border: 1px solid #ccc;
        width: 250px;
    }

    .table-container {
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 6px 16px rgba(0,0,0,0.08);
    }

    table {
        width: 100%;
        border-collapse: collapse;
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

    td video {
        max-width: 180px;
        height: auto;
        border-radius: 6px;
        transition: transform 0.3s;
    }

    td video:hover {
        transform: scale(1.05);
    }

    .badge {
        display: inline-block;
        padding: 4px 10px;
        background: #3498db;
        color: white;
        border-radius: 12px;
        font-size: 12px;
        font-weight: 600;
    }

    td a {
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 600;
        text-decoration: none;
        color: white;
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

    td a.add {
        background: #059669;
    }

    td a.add:hover {
        background: #047857;
    }

    footer {
        background: #0c1b36;
        color: white;
        text-align: center;
        padding: 12px;
        font-size: 14px;
        margin-top: 40px;
    }

    @media(max-width: 768px) {
        td video {
            max-width: 140px;
        }

        th, td {
            font-size: 13px;
            padding: 10px;
        }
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
    <h2>Lecture List</h2>

    <div class="search-bar">
        <input type="text" placeholder="🔍 Search lecture...">
    </div>

    <div class="table-container">
        <table>
            <tr>
                <th>Lecture Id</th>
                <th>Course Name</th>
                <th>Lecture Title</th>
                <th>Video</th>
                <th>Delete</th>
            </tr>

            <c:forEach var="lecture" items="${list}">
                <tr>
                    <td>${lecture.id}</td>
                    <td><span class="badge">${lecture.course.cName}</span></td>
                    <td>${lecture.videoName}</td>
                    <td>
                        <video controls>
                            <source src="/play/${lecture.id}" type="video/mp4">
                        </video>
                    </td>
                    <td>
                        <a href="/deletelecture/${lecture.id}" class="delete">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</div>

<footer>
    <p>© 2025 E-Learning. All Rights Reserved.</p>
</footer>

</body>
</html>
