<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Contact List - E-Learning</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
  <style>
    body {
      font-family: 'Poppins', sans-serif;
      background: #f4f6f9;
      margin: 0;
      padding: 0;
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
      transition: 0.3s;
    }
    nav a:hover {
      text-decoration: underline;
    }
    .container {
      flex: 1;
      padding: 40px 20px;
      max-width: 1100px;
      margin: auto;
      width: 100%;
    }
    h2 {
      text-align: center;
      margin-bottom: 30px;
      font-size: 26px;
      color: #0c1b36;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      background: #fff;
      border-radius: 12px;
      overflow: hidden;
      box-shadow: 0 8px 18px rgba(0,0,0,0.08);
    }
    th, td {
      padding: 14px 18px;
      text-align: left;
    }
    th {
      background: #0c1b36;
      color: #fff;
      font-weight: 600;
      font-size: 15px;
    }
    tr:nth-child(even) {
      background: #f9fafc;
    }
    tr:hover {
      background: #eef2f7;
    }
    td {
      font-size: 14px;
    }
    a.delete-btn {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 6px 14px;
      font-size: 13px;
      font-weight: 600;
      border-radius: 6px;
      text-decoration: none;
      background: #dc2626;
      color: #fff;
      transition: background 0.3s ease;
    }
    a.delete-btn:hover {
      background: #b91c1c;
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
      <a href="/contactus">Contact us</a>
    </nav>
  </header>

  <div class="container">
    <h2>Contact List</h2>
    <table>
      <tr>
        <th>Contact Id</th>
        <th>Full Name</th>
        <th>Email</th>
        <th>Message</th>
        <th>Delete</th>
      </tr>

      <c:forEach var="data" items="${list}">
        <tr>
          <td>${data.id}</td>
          <td>${data.fullName}</td>
          <td><i class="fa-solid fa-envelope"></i> ${data.email}</td>
          <td>${data.msg}</td>
          <td>
            <a href="/deletecontact/${data.id}" class="delete-btn">
              <i class="fa-solid fa-trash"></i> Delete
            </a>
          </td>
        </tr>
      </c:forEach>
    </table>
  </div>

  <footer>
    <p>© 2025 E-Learning. All Rights Reserved.</p>
  </footer>
</body>
</html>
