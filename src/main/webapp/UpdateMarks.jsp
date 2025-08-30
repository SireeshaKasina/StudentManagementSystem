<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.*"
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
  body, html {
    margin: 0;
    padding: 0;
    height: 100%;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1470&q=80') no-repeat center center fixed;
    background-size: cover;
    color: #333;
  }

  .container {
    max-width: 600px;
    margin: 80px auto;
    background: rgba(255, 255, 255, 0.94);
    padding: 30px 40px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    transition: box-shadow 0.3s, border 0.3s;
    cursor: pointer;
  }

  .container:hover {
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
    border: 2px solid #3498db;
  }

  .container.clicked {
    box-shadow: 0 0 20px rgba(41, 128, 185, 0.6);
    border: 3px solid #2980b9;
  }

  h2 {
    text-align: center;
    color: #1e3d59;
    margin-bottom: 20px;
  }

  .msg {
    font-size: 18px;
    color: #2c3e50;
    margin-bottom: 20px;
  }

  a {
    display: inline-block;
    margin: 10px 10px 0 0;
    padding: 10px 18px;
    background-color: #3498db;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
    transition: background-color 0.3s, box-shadow 0.3s;
  }

  a:hover {
    background-color: #1c6ea4;
    box-shadow: 0 0 10px rgba(30, 80, 120, 0.5);
  }
</style>
</head>
<body>

<%
  AdminBean ab = (AdminBean)session.getAttribute("abean");
  String msg = (String)request.getAttribute("msg");
%>

<div class="container" id="adminBox">
  <h2>Admin Dashboard</h2>
  <div class="msg">Page belongs to Admin: <%= ab.getfName() %></div>
  <div class="msg"><%= msg %></div>

  <a href="Student.html">Add Student</a>
  <a href="view">View All Students</a>
  <a href="logout">Logout</a>
</div>

<script>
  // Highlight effect on click
  document.addEventListener("DOMContentLoaded", function () {
    const box = document.getElementById("adminBox");
    box.addEventListener("click", function () {
      box.classList.toggle("clicked");
    });
  });
</script>

</body>
</html>
