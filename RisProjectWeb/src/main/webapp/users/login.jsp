<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<title>Login</title>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">
</head>

</head>

<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand">Turistički Aranžmani</a>
	</nav>
	<div class="container mt-5">
		<h2 class="text-center">Prijava korisnika</h2>
		<form action="/risTourist/users/loginProcess" method="post">
			<div class="form-group">
				<label for="username">Korisničko ime</label> <input type="text"
					class="form-control" id="username" name="username" required>
			</div>
			<div class="form-group">
				<label for="password">Lozinka</label> <input type="password"
					class="form-control" id="password" name="password" required>
			</div>
			<div class="form-group">
				<button type="submit" class="btn btn-primary btn-block">Prijavi
					se</button>
			</div>
			<div class="form-group">
				<p class="text-danger">${errorMessage}</p>
				<!-- Za ispis greške -->
			</div>
		</form>
		<a href="/risTourist/users/registration">Registruj se</a>

	</div>

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
	<script
		src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>

</html>
