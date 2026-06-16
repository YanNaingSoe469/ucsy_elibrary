<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Category Form</title>
</head>
<body>
	<form action = "${pageContext.request.contextPath}/CategoryHandler" method = "post">
		<input type = "text" name = "cat_title"/><br/>
		<input type = "text" name = "cat_pic"/><br/>
		<input type = "submit" value = "POST"/>
	</form>
	<a href = "${pageContext.request.contextPath}/CategoryHandler">Cat List </a>
</body>
</html>