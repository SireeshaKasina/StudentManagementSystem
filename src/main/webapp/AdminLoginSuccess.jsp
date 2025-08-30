<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.AdminBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Admin Dashboard</title>

<style>
  @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

  * {
    box-sizing: border-box;
  }

  html, body {
    height: 100%;
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background-image:
      linear-gradient(135deg, rgba(245, 210, 180, 0.25), rgba(220, 200, 170, 0.25)),
      url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1470&q=80');
    background-size: cover;
    background-position: center center;
    position: relative;
    color: #4a4a4a;
  }

  body::before {
    content: "";
    position: fixed;
    top: 0; left: 0; right: 0; bottom: 0;
    background-color: rgba(220, 225, 230, 0.25);
    z-index: 0;
    backdrop-filter: brightness(1.15) contrast(1.1);
  }

  .container {
    position: relative;
    z-index: 1;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
  }

  .card {
    background: linear-gradient(145deg, rgba(255,255,255,0.82), rgba(245,245,245,0.95));
    border-radius: 20px;
    padding: 42px 52px;
    max-width: 420px;
    width: 100%;
    box-shadow: 0 12px 40px rgba(0, 0, 0, 0.18);
    backdrop-filter: blur(10px);
    -webkit-backdrop-filter: blur(10px);
    text-align: center;
    color: #3a3a3a;
    transition: background 0.35s ease, box-shadow 0.35s ease, transform 0.3s ease;
    cursor: default;
  }

  .card:hover,
  .card:focus {
    background: linear-gradient(145deg, rgba(255,255,255,1), rgba(245,245,245,1));
    box-shadow: 0 18px 48px rgba(0, 0, 0, 0.3);
    outline: none;
    cursor: pointer;
    transform: translateY(-5px);
  }

  .card h1 {
    margin: 0 0 20px 0;
    font-weight: 700;
    font-size: 2.8rem;
    color: #444b44;
  }

  .card p {
    margin-bottom: 40px;
    font-size: 1.15rem;
    color: #555;
  }

  .btn {
    display: block;
    background: linear-gradient(135deg, #8eac7f, #b9cc9a);
    color: #f9faf8;
    font-weight: 600;
    font-size: 1.1rem;
    padding: 14px 0;
    border-radius: 14px;
    margin-bottom: 18px;
    text-decoration: none;
    box-shadow: 0 6px 20px rgba(141, 172, 128, 0.65);
    transition: background 0.3s ease, transform 0.25s ease, box-shadow 0.3s ease;
  }

  .btn:hover,
  .btn:focus {
    background: linear-gradient(135deg, #a9c584, #d2e0b4);
    box-shadow: 0 9px 26px rgba(162, 197, 139, 0.85);
    transform: scale(1.06);
    outline: none;
  }

  @media (max-width: 480px) {
    .card {
      padding: 32px 36px;
    }

    .card h1 {
      font-size: 2.2rem;
    }

    .btn {
      font-size: 1.05rem;
      padding: 12px 0;
    }
  }
</style>

</head>
<body>

<div class="container">
  <div class="card" tabindex="0" aria-label="Admin Dashboard">
    <h1>Admin Dashboard</h1>
    <p>
      <%
        AdminBean ab = (AdminBean) session.getAttribute("abean");
        if (ab != null) {
          out.print("Welcome, " + ab.getfName() + "!");
        } else {
          out.print("Welcome, Admin!");
        }
      %>
      <br />
      You have successfully logged in.
    </p>

    <a href="Student.html" class="btn" role="button" aria-label="Add Student">➕ Add Student</a>
    <a href="view" class="btn" role="button" aria-label="View All Students">📋 View All Students</a>
    <a href="logout" class="btn" role="button" aria-label="Logout">🚪 Logout</a>
  </div>
</div>

</body>
</html>
