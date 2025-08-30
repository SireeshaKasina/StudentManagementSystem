<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.AdminBean"
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Added Successfully</title>
<style>
  /* Full page background image with dark overlay */
  body, html {
    height: 100%;
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: url('https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1470&q=80') no-repeat center center fixed;
    background-size: cover;
    color: #f0f0f0;
  }

  body::before {
    content: "";
    position: fixed;
    top: 0; left: 0; right: 0; bottom: 0;
    background-color: rgba(0,0,0,0.6); /* dark overlay for readability */
    z-index: -1;
  }

  /* Center content vertically and horizontally */
  .centered {
    height: 100vh;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    padding: 0 20px;
  }

  /* Admin and success message styles */
  .admin-name {
    font-size: 1.5rem;
    margin-bottom: 15px;
    font-weight: 600;
    text-shadow: 0 0 5px rgba(0,0,0,0.7);
  }

  .success-msg {
    font-size: 1.25rem;
    margin-bottom: 40px;
    font-weight: 700;
    color: #90ee90; /* light green for success */
    text-shadow: 0 0 5px rgba(0,0,0,0.7);
  }

  /* Styled buttons */
  .btn-group {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    justify-content: center;
  }

  a.button {
    background-color: #0077cc;
    color: white;
    padding: 12px 28px;
    border-radius: 30px;
    text-decoration: none;
    font-weight: 600;
    box-shadow: 0 4px 10px rgba(0,119,204,0.4);
    transition: background-color 0.3s ease, box-shadow 0.3s ease, transform 0.2s ease;
  }

  a.button:hover {
    background-color: #0099ff; /* brighter blue */
    box-shadow: 0 8px 20px rgba(0, 153, 255, 0.8);
    transform: scale(1.05);
  }

  @media (max-width: 480px) {
    .btn-group {
      flex-direction: column;
      gap: 15px;
    }
    a.button {
      width: 100%;
      padding: 14px 0;
      border-radius: 12px;
    }
  }
</style>
</head>
<body>
  <div class="centered">
    <%
      AdminBean ab = (AdminBean) session.getAttribute("abean");
      String msg = (String) request.getAttribute("msg");
      if (ab == null) {
          out.println("<div class='admin-name'>Session expired or user not logged in.</div>");
      } else {
          out.println("<div class='admin-name'>Page belongs to Admin: " + ab.getfName() + "</div>");
      }
      if (msg != null) {
          out.println("<div class='success-msg'>" + msg + "</div>");
      }
    %>
    <div class="btn-group">
      <a href="Student.html" class="button">Add Student</a>
      <a href="view" class="button">View All Students</a>
      <a href="logout" class="button">Logout</a>
    </div>
  </div>
</body>
</html>
