<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard - E-Learning</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f6f9;
            color: #333;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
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
            transition: 0.3s;
        }
        nav a:hover {
            text-decoration: underline;
        }
        .container {
            padding: 50px 20px;
            display: flex;
            justify-content: center;
            flex: 1;
        }
        .dashboard {
            max-width: 900px;
            width: 100%;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 35px;
        }
        .card {
            background: white;
            border-radius: 16px;
            padding: 40px 25px;
            text-align: center;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease, background 0.3s;
            position: relative;
            overflow: hidden;
        }
        .card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 6px;
            background: linear-gradient(90deg, #0c1b36, #2563eb);
            border-radius: 16px 16px 0 0;
        }
        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 28px rgba(0,0,0,0.15);
            background: #fdfdfd;
        }
        .card i {
            font-size: 48px;
            margin-bottom: 20px;
            color: #fff;
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            padding: 18px;
            border-radius: 50%;
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        }
        .card h3 {
            margin: 15px 0 25px;
            font-size: 20px;
            font-weight: 600;
            color: #0c1b36;
        }
        .card a {
            display: inline-block;
            padding: 12px 28px;
            font-size: 15px;
            font-weight: 600;
            border-radius: 8px;
            text-decoration: none;
            background: #0c1b36;
            color: #fff;
            transition: background 0.3s ease;
        }
        .card a:hover {
            background: #2563eb;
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
    <h1>Student Dashboard</h1>
    <nav>
        <a href="/">Home</a>
        <a href="/aboutus">About us</a>
    </nav>
</header>

<div class="container">
    <div class="dashboard">
        <div class="card">
            <i class="fa-solid fa-list"></i>
            <h3>View Courses</h3>
            <a href="/courselistforstudent">Open</a>
        </div>
        <div class="card">
            <i class="fa-solid fa-user-graduate"></i>
            <h3>My Profile</h3>
            <a href="/studentprofile/${data}">Open</a>
        </div>
    </div>
</div>

<footer>
    <p>© 2025 E-Learning. All Rights Reserved.</p>
</footer>
</body>
</html>
