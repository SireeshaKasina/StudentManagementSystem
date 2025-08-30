<%@page import="test.StudentBean"%>
<%@page import="test.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Marks</title>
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

  .form-container {
    max-width: 500px;
    margin: 60px auto;
    background: rgba(255, 255, 255, 0.95);
    padding: 30px 40px;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
    transition: box-shadow 0.3s, border 0.3s;
    cursor: pointer;
  }

  .form-container:hover {
    box-shadow: 0 12px 35px rgba(0, 0, 0, 0.3);
    border: 2px solid #6bb6ff;
  }

  .form-container.clicked {
    border: 3px solid #3498db;
    box-shadow: 0 0 20px rgba(52, 152, 219, 0.7);
  }

  h2 {
    text-align: center;
    color: #1e3d59;
    margin-bottom: 20px;
  }

  label {
    font-weight: bold;
    display: block;
    margin-top: 12px;
    margin-bottom: 5px;
    color: #1f4f75;
  }

  input[type="text"] {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 16px;
    transition: border-color 0.3s, box-shadow 0.3s;
  }

  input[type="text"]:focus {
    border-color: #3498db;
    box-shadow: 0 0 5px rgba(52, 152, 219, 0.5);
    outline: none;
  }

  input[type="submit"] {
    margin-top: 20px;
    width: 100%;
    padding: 12px;
    background-color: #3e8ed0;
    color: white;
    font-size: 16px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
    transition: background-color 0.3s, box-shadow 0.3s;
  }

  input[type="submit"]:hover {
    background-color: #296aa8;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
  }

  .admin-info {
    text-align: center;
    margin-bottom: 20px;
    font-size: 18px;
    color: #2c3e50;
  }
</style>
</head>
<body>

<%
  AdminBean ab = (AdminBean)session.getAttribute("abean");
  StudentBean sb = (StudentBean)request.getAttribute("sbean");
%>

<div class="form-container" id="editBox">
  <h2>Edit Student Marks</h2>
  <div class="admin-info">
    Page belongs to Admin: <%= ab.getfName() %>
  </div>

  <form action="update" method="post">
    <input type="hidden" name="rollno" value="<%= sb.getRollNo() %>">

    <label>Core Java:</label>
    <input type="text" name="corejava" value="<%= sb.getMk().getCoreJava() %>">

    <label>Advanced Java:</label>
    <input type="text" name="advjava" value="<%= sb.getMk().getAdvJava() %>">

    <label>UI:</label>
    <input type="text" name="ui" value="<%= sb.getMk().getUi() %>">

    <label>DB:</label>
    <input type="text" name="db" value="<%= sb.getMk().getDb() %>">

    <label>Tools:</label>
    <input type="text" name="tools" value="<%= sb.getMk().getTools() %>">

    <input type="submit" value="Update Marks">
  </form>
</div>

<script>
  // Highlight box on click
  document.addEventListener("DOMContentLoaded", function () {
    const box = document.getElementById("editBox");
    box.addEventListener("click", function () {
      box.classList.toggle("clicked");
    });
  });
</script>

</body>
</html>
