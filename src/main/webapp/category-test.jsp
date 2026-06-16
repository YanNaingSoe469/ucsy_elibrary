<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Categories</title>
</head>
<body>

	<p>${flag}</p>
	<h1>Added Categories</h1>
	<ul>
		<c:forEach var = "cat" items="${categories}">
			<li>${cat.categoryTitle}</li>
		</c:forEach>
	</ul>
	
	<a href = "${pageContext.request.contextPath}/category-form.jsp">Go to form</a>
	
</body>
</html>