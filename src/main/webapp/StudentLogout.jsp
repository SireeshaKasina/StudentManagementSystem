<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
session.removeAttribute("sbean");
session.removeAttribute("alist");
session.invalidate();
out.println("Student LoggedOut Successfully...<br>");
%>
</body>
</html>