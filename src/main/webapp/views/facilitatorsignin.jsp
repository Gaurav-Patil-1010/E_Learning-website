<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Facilitator SignIn - E-Learning</title>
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
            max-width: 450px;
            margin: 50px auto;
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
            background: #f0fdf4;
            border: 1px solid #22c55e;
            padding: 10px;
            margin: 15px 0;
            border-radius: 5px;
            color: #166534;
            font-weight: bold;
        }
        form label {
            display: block;
            margin: 12px 0 5px;
            font-weight: 600;
        }
        form input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .form-actions {
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        form button {
            padding: 10px 18px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        form button:hover {
            background: #1e40af;
        }
        .forgot {
            font-size: 14px;
            text-decoration: none;
            color: #2563eb;
        }
        .forgot:hover {
            text-decoration: underline;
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
        <a href="/facilitatorsignup">SignUp</a>
    </nav>
</header>

<div class="container">
    <h2>Facilitator Login</h2>

    <!-- Success/Logout Message -->
    <c:if test="${flag.equals('false') }">
    
    	<div class="message" style="color: red">
        	Sign up first..!!!!!
    	</div>
    
    </c:if>

    <form action="/faccheck" method="post">
        <label for="loginId">Login</label>
        <input type="text" id="loginId" name="loginId" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="pwd" required>

        <div class="form-actions">
            <button type="submit">SignIn</button>
            <a href="#" class="forgot">Forget Password ?</a>
        </div>
    </form>
</div>

</body>
</html>
