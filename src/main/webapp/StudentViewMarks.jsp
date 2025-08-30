<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.*"
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
StudentBean sb = (StudentBean)request.getAttribute("sbean");
out.println("Page belongs to Student:"+sb.getName()+"<br>");
out.println("Student Details: "+"<br>");
out.println("RollNo:"+sb.getRollNo()+"<br>"
		+"CoreJava:"+sb.getMk().getCoreJava()+"<br>"
		+"AdvJava:"+sb.getMk().getAdvJava()+"<br>"
		+"UI:"+sb.getMk().getUi()+"<br>"
		+"DB:"+sb.getMk().getDb()+"<br>"
		+"Tools:"+sb.getMk().getTools()+"<br>");		
%>
<a href="stulogout">Logout</a>
</body>
</html>