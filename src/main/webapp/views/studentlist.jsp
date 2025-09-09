<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student List - E-Learning</title>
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
        background: #0c1b36; /* Dark Blue */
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
        transition: 0.3s;
    }
    nav a:hover {
        text-decoration: underline;
    }
    .container {
        flex: 1;
        padding: 40px 20px;
    }
    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #0c1b36;
        font-weight: 600;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 6px 16px rgba(0,0,0,0.08);
    }
    th, td {
        padding: 14px 18px;
        text-align: center;
    }
    th {
        background: #0c1b36; /* dark blue */
        color: white;
        font-weight: 600;
        font-size: 15px;
    }
    tr:nth-child(even) {
        background: #f9fafb;
    }
    tr:hover {
        background: #f1f5f9;
    }
    td a {
        text-decoration: none;
        padding: 6px 12px;
        border-radius: 6px;
        font-size: 14px;
        font-weight: 600;
        background: #dc2626; /* red */
        color: white;
        transition: background 0.3s;
    }
    td a:hover {
        background: #991b1b;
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
    </nav>
</header>

<div class="container">
    <h2>Student List</h2>

    <table>
        <tr>
            <th>Id</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Login Id</th>
            <th>Password</th>
            <th>Contact No</th>
            <th>Gender</th>
            <th>Delete</th>
        </tr>

        <c:forEach var="stud" items="${list}">
            <tr>
                <td>${stud.id }</td>
                <td>${stud.fName }</td>
                <td>${stud.lName}</td>
                <td>${stud.email}</td>
                <td>${stud.loginId}</td>
                <td>${stud.pwd}</td>
                <td>${stud.contactNo}</td>
                <td>${stud.gender}</td>
                <td><a href="/delete/${stud.id}">Delete</a></td>
            </tr>
        </c:forEach>
    </table>
</div>

<footer>
    <p>© 2025 E-Learning. All Rights Reserved.</p>
</footer>

</body>
</html>
