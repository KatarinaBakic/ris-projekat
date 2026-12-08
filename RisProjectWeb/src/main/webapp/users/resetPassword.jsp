<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<meta charset="UTF-8">
<title>Reset lozinke | Turistički Aranžmani</title>
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<link rel="stylesheet" type="text/css" href="../css/login.css">
<style>
/* Šira centralizovana kartica */
.login-container {
	max-width: 400px; /* prošireno sa 400px */
	width: 100%;

	padding: 30px;
	border: 1px solid #ddd;
	border-radius: 10px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	background-color: #fff;
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand font-weight ml-3" href="/risTourist/"> <i
			class="fas fa-map-marked-alt mr-2"></i>Turistički Aranžmani
		</a>
	</nav>

	<div class="login-container">
		<h2 class="text-center mb-4">Reset lozinke</h2>

		<form action="/risTourist/users/resetPassword" method="post">
			<input type="hidden" name="token" value="${token}">


			<div class="form-group">
				<input type="password"
					class="form-control" id="password" name="password"
					placeholder="Unesite novu lozinku" required>
			</div>
			<button type="submit" class="btn btn-outline-primary btn-block">Promeni
				lozinku</button>

			<c:if test="${not empty errormessage}">
				<div class="alert alert-danger mt-3">${errormessage}</div>
			</c:if>
			<c:if test="${not empty message}">
				<div class="alert alert-success mt-3">${message}</div>
			</c:if>

		</form>

		<div class="text-center mt-3">
			<a href="/risTourist/users/login">Nazad na prijavu</a>
		</div>
	</div>

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
	<script
		src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
