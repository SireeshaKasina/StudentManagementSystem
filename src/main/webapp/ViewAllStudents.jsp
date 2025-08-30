<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.*,java.util.*"
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View All Students</title>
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
    max-width: 1000px;
    margin: 50px auto;
    background: rgba(255, 255, 255, 0.92);
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.2);
  }

  h2 {
    text-align: center;
    color: #1e3d59;
    margin-bottom: 25px;
  }

  .admin-info {
    text-align: center;
    font-weight: bold;
    font-size: 18px;
    color: #244f6e;
    margin-bottom: 25px;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    font-size: 16px;
  }

  thead {
    background-color: #d2e4f5;
  }

  thead th {
    padding: 12px;
    color: #10375c;
    border-bottom: 2px solid #91bce5;
    text-align: center;
  }

  tbody tr {
    background-color: #f9fbff;
    transition: background-color 0.3s ease;
  }

  tbody tr:hover {
    background-color: #cbe1fd;
  }

  tbody td {
    padding: 10px;
    text-align: center;
    border-bottom: 1px solid #e2eaf3;
  }

  .view-link {
    background-color: #2a6592;
    color: white;
    padding: 6px 14px;
    border-radius: 5px;
    text-decoration: none;
    font-weight: 600;
    transition: background-color 0.3s, box-shadow 0.3s;
  }

  .view-link:hover {
    background-color: #1c476a;
    box-shadow: 0 0 8px rgba(30, 80, 120, 0.6);
  }

  .no-data {
    text-align: center;
    font-size: 18px;
    color: #c0392b;
    margin-top: 30px;
  }
</style>

</head>
<body>
  <div class="container">
    <h2>All Students</h2>

    <%
      AdminBean ab = (AdminBean)session.getAttribute("abean");
      ArrayList<StudentBean> al = (ArrayList<StudentBean>)session.getAttribute("alist");

      if (ab != null) {
    %>
      <div class="admin-info">Page belongs to Admin: <%= ab.getfName() %></div>
    <%
      } else {
    %>
      <div class="admin-info" style="color:#c0392b;">Admin info not found. Please login.</div>
    <%
      }

      if (al == null || al.size() == 0) {
    %>
      <div class="no-data">No Students Available...</div>
    <%
      } else {
    %>
      <table>
        <thead>
          <tr>
            <th>Roll No</th>
            <th>Name</th>
            <th>Course</th>
            <th>Total Marks</th>
            <th>Percentage</th>
            <th>Result</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <%
            for (StudentBean sb : al) {
          %>
          <tr>
            <td><%= sb.getRollNo() %></td>
            <td><%= sb.getName() %></td>
            <td><%= sb.getCourse() %></td>
            <td><%= sb.getTotMarks() %></td>
            <td><%= String.format("%.2f", sb.getPer()) %> %</td>
            <td><%= sb.getResult() %></td>
            <td><a href="viewm?rollno=<%= sb.getRollNo() %>" class="view-link">View Marks</a></td>
          </tr>
          <%
            }
          %>
        </tbody>
      </table>
    <%
      }
    %>
  </div>
</body>
</html>
