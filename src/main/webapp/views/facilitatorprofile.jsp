<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Facilitator Profile - E-Learning</title>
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
        form input[type="email"],
        form input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .gender-options {
            margin: 8px 0 15px;
        }
        .gender-options label {
            margin-right: 15px;
            font-weight: normal;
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
    <h2>Update Facilitator Profile</h2>

    <!-- Success Message -->
    <c:if test="${flag}">
        <div class="message">
            Profile Updated Successfully!!!
        </div>
    </c:if>

    <form action="/updatefacilitatorprofile" method="post">
        <input type="hidden" name="id" value="${data.id}">

        <label for="fname">First Name</label>
        <input type="text" id="fname" name="fName" value="${data.fName}" required>

        <label for="lname">Last Name</label>
        <input type="text" id="lname" name="lName" value="${data.lName}" required>

        <label for="loginId">Login ID</label>
        <input type="text" id="loginId" name="loginId" value="${data.loginId}" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" value="${data.email}" required>

        <label for="pwd">Password</label>
        <input type="password" id="pwd" name="pwd" value="${data.pwd}" required>

        <label for="contact">Contact No</label>
        <input type="text" id="contact" name="contactNo" value="${data.contactNo}" required>

        <label>Gender</label>
        <div class="gender-options">
            <label><input type="radio" name="gender" value="Male" ${data.gender=='Male' ? 'checked' : ''}> Male</label>
            <label><input type="radio" name="gender" value="Female" ${data.gender=='Female' ? 'checked' : ''}> Female</label>
            <label><input type="radio" name="gender" value="Other" ${data.gender=='Other' ? 'checked' : ''}> Other</label>
        </div>

        <label for="expertise">Expertise</label>
        <input type="text" id="expertise" name="expertise" value="${data.expertise}" required>

        <input type="hidden" name="cPwd" value="${data.cPwd}">

        <button type="submit">Update Profile</button>
    </form>
</div>

</body>
</html>
