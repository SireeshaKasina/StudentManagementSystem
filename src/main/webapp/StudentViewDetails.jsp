<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="test.*,java.util.*"
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
StudentBean sb=(StudentBean)session.getAttribute("sbean");
ArrayList<StudentBean> al =(ArrayList<StudentBean>)session.getAttribute("alist");
out.println("Page belongs to Student:"+sb.getName()+"<br>");
	
out.println(sb.getRollNo()+"&nbsp&nbsp"
		+sb.getName()+"&nbsp&nbsp"
		+sb.getCourse()+"&nbsp&nbsp"
		+sb.getTotMarks()+"&nbsp&nbsp"
		+sb.getPer()+"&nbsp&nbsp"
		+sb.getResult()+"&nbsp&nbsp"+

"<a href='stuviewm?rollno="+sb.getRollNo()+"'>ViewMarks</a><br>");
%>
<button><a href="stulogout">Logout</a></button>
</body>
</html>