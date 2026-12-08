<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="sr">
<head>
<meta charset="UTF-8">
<title>Registracija | Turistički Aranžmani</title>
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Font Awesome za ikonice -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<link rel="stylesheet" type="text/css" href="../css/registration.css">
</head>

<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand font-weight ml-3" href="/risTourist/"><i
			class="fas fa-map-marked-alt mr-2"></i>Turistički Aranžmani</a>
	</nav>

	<div class="register-container">


		
		<h2 class="text-center mb-4">Registracija korisnika</h2>

		<form action="/risTourist/users/createUser" method="post">
			<div class="form-group">
				<label for="username">Korisničko ime</label> <input type="text"
					class="form-control" id="username" name="username"
					placeholder="Unesite korisničko ime" >
			</div>

			<div class="form-group">
				<label for="password">Lozinka</label> <input type="password"
					class="form-control" id="password" name="password"
					placeholder="Unesite lozinku" >
			</div>

			<div class="form-group">
				<label for="firstName">Ime</label> <input type="text"
					class="form-control" id="firstName" name="firstName"
					placeholder="Unesite ime" >
			</div>

			<div class="form-group">
				<label for="lastName">Prezime</label> <input type="text"
					class="form-control" id="lastName" name="lastName"
					placeholder="Unesite prezime" >
			</div>

			<div class="form-group">
				<label for="email">Email adresa</label> <input type="email"
					class="form-control" id="email" name="email"
					placeholder="Unesite email" >
			</div>

			<button type="submit" class="btn btn-primary btn-block mt-3">Registruj
				se</button>

			<c:if test="${not empty errorMessage}">
				<p class="text-danger mt-3">${errorMessage}</p>
			</c:if>
			<c:if test="${not empty successMessage}">
				<div class="alert alert-success" role="alert">${successMessage}</div>
			</c:if>
		</form>

		<div class="login-link">
			<p>
				Već imate nalog? <a href="/risTourist/users/login">Prijavite se</a>
			</p>
		</div>
	</div>

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
	<script
		src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
