<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>E-Learning</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet"/>
  <style>
    * {margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif;}
    body {background:#f8fafc; color:#222; line-height:1.6;}

    /* Navbar */
    .navbar {
      display:flex; justify-content:space-between; align-items:center;
      padding:20px 60px; background:#0c1b36; color:white;
      position:sticky; top:0; z-index:1000;
    }
    .logo {font-size:26px; font-weight:700; color:#f44336;}
    .nav-links a {
      color:white; margin-left:25px; text-decoration:none; font-weight:500;
      transition:0.3s;
    }
    .nav-links a:hover {color:#f44336;}

    /* Hero Section */
    .hero {
      display:flex; align-items:center; justify-content:space-between;
      padding:80px 10%; background:linear-gradient(135deg,#0c1b36,#1e293b);
      color:white;
    }
    .hero-text {max-width:520px;}
    .hero-text h1 {font-size:48px; font-weight:700; margin-bottom:20px;}
    .hero-text p {font-size:18px; margin-bottom:30px; color:#d1d5db;}
    .hero-text button {
      padding:14px 32px; border:none; border-radius:6px;
      background:#f44336; color:white; font-size:16px; font-weight:600;
      cursor:pointer; transition:0.3s;
    }
    .hero-text button:hover {background:#c53030;}
    .hero img {width:420px; border-radius:12px; box-shadow:0 8px 20px rgba(0,0,0,0.25);}

    /* Cards */
    .cards {
      display:flex; justify-content:center; gap:30px; flex-wrap:wrap;
      padding:70px 10%;
    }
    .card-link {
      text-decoration:none; color:inherit; flex:1 1 280px;
    }
    .card {
      background:white; border-radius:12px;
      padding:30px; text-align:center;
      box-shadow:0 4px 15px rgba(0,0,0,0.08);
      transition:transform 0.3s, box-shadow 0.3s;
      height:100%;
    }
    .card:hover {
      transform:translateY(-8px);
      box-shadow:0 10px 25px rgba(0,0,0,0.15);
    }
    .card h3 {font-size:22px; margin-bottom:12px; color:#0c1b36;}
    .card p {color:#555;}

    /* Roles */
    .roles {
      display:flex; justify-content:center; gap:40px; flex-wrap:wrap;
      padding:60px 10%;
    }
    .role-box {
      flex:1 1 320px; background:#fff; padding:35px; border-radius:12px;
      box-shadow:0 4px 18px rgba(0,0,0,0.08); text-align:center;
      transition:transform 0.3s;
    }
    .role-box:hover {transform:translateY(-6px);}
    .role-box h2 {margin-bottom:20px; color:#0c1b36;}
    .role-box a {
      display:inline-block; margin:10px 8px; padding:12px 24px;
      background:#0c1b36; color:white; border-radius:6px;
      text-decoration:none; font-weight:600; transition:0.3s;
    }
    .role-box a:hover {background:#f44336;}

    /* Footer */
    footer {
      background:#0c1b36; color:white; text-align:center;
      padding:20px; font-size:14px;
    }

    @media(max-width:900px){
      .hero {flex-direction:column; text-align:center;}
      .hero img {margin-top:30px; width:90%;}
    }
  </style>
</head>
<body>

<!-- Navbar -->
<header class="navbar">
  <div class="logo">E-Learn</div>
  <div class="nav-links">
    <a href="/">Home</a>
    <a href="/aboutus">About</a>
    <a href="/contactus">Contact</a>
  </div>
</header>

<!-- Hero -->
<section class="hero">
  <div class="hero-text">
    <h1>Empower Your Learning</h1>
    <p>Join thousands of learners and facilitators in building skills for tomorrow. Learn, grow, and succeed with our e-learning platform.</p>
   	<a href="/studsignin"> <button>Explore Courses</button></a>
  </div>
</section>

<!-- Cards (Clickable) -->
<section class="cards">
  <a href="/studsignin" class="card-link">
    <div class="card">
      <h3>📚 Courses</h3>
      <p>Access a wide range of curated courses across multiple disciplines.</p>
    </div>
  </a>
  <a href="/aboutus" class="card-link">
    <div class="card">
      <h3>ℹ️ About Us</h3>
      <p>Discover our mission, vision, and the value we bring to learners.</p>
    </div>
  </a>
  <a href="/contactus" class="card-link">
    <div class="card">
      <h3>📞 Contact</h3>
      <p>Have queries? Get in touch with our support team anytime.</p>
    </div>
  </a>
</section>

<!-- Roles -->
<section class="roles">
  <div class="role-box">
    <h2>Student</h2>
    <a href="/studsignin">Signin</a>
    <a href="/studentsignup">Signup</a>
  </div>
  <div class="role-box">
    <h2>Facilitator</h2>
    <a href="/facilitatorsignin">Signin</a>
    <a href="/facilitatorsignup">Signup</a>
  </div>
</section>

<!-- Footer -->
<footer>
  <p>© 2025 E-Learning. All Rights Reserved.</p>
</footer>

</body>
</html>
