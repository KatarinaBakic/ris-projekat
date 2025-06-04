<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<title>Login</title>
</head>
<body>
	<h2>Inbox</h2>
	<c:forEach var="message" items="${messages}">
		<div>
			<strong>Od korisnika:</strong>
			<c:out value="${message.user2.username}" />
			<!-- Korisničko ime pošiljaoca -->
			<p>
				<c:out value="${message.content}" />
			</p>
			<p>
				<small><c:out value="${message.timestamp}" /></small>
			</p>
		</div>
	</c:forEach>

</body>
</html>
