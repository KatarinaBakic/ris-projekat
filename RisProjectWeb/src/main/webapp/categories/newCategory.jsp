<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!-- 
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Početna - Turistički aranžmani</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand" href="/risTourist/">Turistički Aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<c:if test="${user.role == 'ROLE_ADMIN'}">
					<li class="nav-item"><a class="nav-link"
						href="/risTourist/categories/new">Dodaj novu kategoriju</li>
				</c:if>

				<c:if test="${user.role == 'ROLE_ADMIN'}">
					<li class="nav-item"><a class="nav-link"
						href="/risTourist/tours/newTourPackage">Dodaj novi aranzman</li>
				</c:if>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages">Poruke</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/destinations/favourites">Omiljene destinacije</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list">Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist">Odjavi
						se</a></li>
			</ul>
		</div>

	</nav>

	<form action="/risTourist/categories/add" method="post">
		<div>
			<label for="name">Naziv kategorije:</label> <input type="text"
				id="name" name="name" maxlength="100" required>
		</div>

		<div>
			<label for="description">Opis kategorije:</label>
			<textarea id="description" name="description" required></textarea>
		</div>

		<button type="submit">Dodaj kategoriju</button>
	</form>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
 -->
