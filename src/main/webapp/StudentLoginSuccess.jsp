<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.*"
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Student Dashboard</title>
<style>
  /* Background and full screen */
  body, html {
    height: 100%;
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: url('https://images.unsplash.com/photo-1556741533-f6acd647d2fb?auto=format&fit=crop&w=1350&q=80') no-repeat center center fixed;
    background-size: cover;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  /* Container box */
  .box {
    background-color: rgba(255, 255, 255, 0.9);
    padding: 30px 40px;
    border-radius: 12px;
    text-align: center;
    width: 320px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    color: #333;
  }

  /* Welcome message */
  .welcome {
    font-size: 1.3rem;
    margin-bottom: 25px;
    font-weight: 600;
  }

  /* Buttons style */
  a.button {
    display: block;
    background-color: #2a77f4;
    color: white;
    text-decoration: none;
    padding: 12px 0;
    border-radius: 8px;
    margin: 12px 0;
    font-weight: 600;
    transition: background-color 0.25s ease;
  }
  a.button:hover {
    background-color: #1547a0;
  }
</style>
<script>
  window.onload = function() {
    var name = "<%= ((StudentBean)session.getAttribute("sbean")).getName() %>";
    console.log("Welcome back, " + name);
  }
</script>
</head>
<body>
  <div class="box">
    <%
      StudentBean sb = (StudentBean)session.getAttribute("sbean");
    %>
    <div class="welcome">Welcome Student: <%= sb.getName() %></div>
    <a class="button" href="viewdetails?rollno=<%= sb.getRollNo() %>">View Details</a>
    <a class="button" href="stulogout">Logout</a>
  </div>
</body>
</html>
