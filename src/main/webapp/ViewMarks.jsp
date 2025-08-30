<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.*"
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Marks View</title>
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
    max-width: 700px;
    margin: 60px auto;
    background: rgba(255, 255, 255, 0.95);
    padding: 30px 40px;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
    transition: box-shadow 0.3s, border 0.3s;
    cursor: pointer;
  }

  .container:hover {
    box-shadow: 0 10px 35px rgba(0, 0, 0, 0.3);
    border: 2px solid #6bb6ff;
  }

  .container.clicked {
    border: 3px solid #3498db;
    box-shadow: 0 0 20px rgba(52, 152, 219, 0.7);
  }

  h2 {
    text-align: center;
    color: #1e3d59;
    margin-bottom: 20px;
  }

  .info {
    margin-bottom: 20px;
    font-size: 18px;
    line-height: 1.8;
  }

  .marks-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
  }

  .marks-table td {
    padding: 10px;
    font-size: 16px;
    border-bottom: 1px solid #ccc;
  }

  .marks-table td.label {
    font-weight: bold;
    color: #1f4f75;
    width: 40%;
  }

  .buttons {
    text-align: center;
    margin-top: 30px;
  }

  .btn {
    display: inline-block;
    margin: 10px;
    padding: 10px 20px;
    background-color: #3e8ed0;
    color: white;
    text-decoration: none;
    font-weight: bold;
    border-radius: 6px;
    transition: background-color 0.3s, box-shadow 0.3s;
  }

  .btn:hover {
    background-color: #296aa8;
    box-shadow: 0 0 8px rgba(0, 0, 0, 0.3);
  }

  .btn.logout {
    background-color: #e74c3c;
  }

  .btn.logout:hover {
    background-color: #c0392b;
  }
</style>
</head>
<body>
  <div class="container" id="mainBox">
    <h2>Student Marks Details</h2>
    <%
      AdminBean ab = (AdminBean)session.getAttribute("abean");
      StudentBean sb = (StudentBean)request.getAttribute("sbean");
    %>

    <div class="info">
      <div><strong>Page belongs to Admin:</strong> <%= ab.getfName() %></div>
      <div><strong>Student Name:</strong> <%= sb.getName() %></div>
      <div><strong>Roll No:</strong> <%= sb.getRollNo() %></div>
    </div>

    <table class="marks-table">
      <tr>
        <td class="label">Core Java</td>
        <td><%= sb.getMk().getCoreJava() %></td>
      </tr>
      <tr>
        <td class="label">Advanced Java</td>
        <td><%= sb.getMk().getAdvJava() %></td>
      </tr>
      <tr>
        <td class="label">UI Technologies</td>
        <td><%= sb.getMk().getUi() %></td>
      </tr>
      <tr>
        <td class="label">Database</td>
        <td><%= sb.getMk().getDb() %></td>
      </tr>
      <tr>
        <td class="label">Tools</td>
        <td><%= sb.getMk().getTools() %></td>
      </tr>
    </table>

    <div class="buttons">
      <a href="edit?rollno=<%= sb.getRollNo() %>" class="btn">Edit Marks</a>
      <a href="Student.html" class="btn">Add Student</a>
      <a href="view" class="btn">View All Students</a>
      <a href="logout" class="btn logout">Logout</a>
    </div>
  </div>

  <script>
    // Click to highlight the container box
    document.addEventListener("DOMContentLoaded", function () {
      const box = document.getElementById("mainBox");
      box.addEventListener("click", function () {
        box.classList.toggle("clicked");
      });
    });
  </script>
</body>
</html>
