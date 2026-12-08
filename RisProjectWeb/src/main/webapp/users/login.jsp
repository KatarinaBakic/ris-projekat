<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Prijava | Turistički Aranžmani</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">


<!-- Font Awesome za ikonice -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

        <link rel="stylesheet" type="text/css" href="../css/login.css">

</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand font-weight ml-3" href="/risTourist/"><i class="fas fa-map-marked-alt mr-2"></i>Turistički Aranžmani</a>
    </nav>

    <div class="login-container">
        <h2 class="text-center mb-4">Prijava korisnika</h2>
        <form action="/risTourist/users/loginProcess" method="post">
            <div class="form-group">
                <label for="username">Korisničko ime</label>
                <input type="text" class="form-control" id="username" name="username" placeholder="Unesite korisničko ime" required>
            </div>
            <div class="form-group">
                <label for="password">Lozinka</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Unesite lozinku" required>
            </div>
            <button type="submit" class="btn btn-outline-primary btn-block">Prijavi se</button>

			<c:if test="${not empty message}">
			    <p class="text-success mt-3">${message}</p>
			</c:if>

            <c:if test="${not empty errorMessage}">
                <p class="text-danger mt-3">${errorMessage}</p>
            </c:if>
        </form>

		<div class="forgot-password-link mt-2 text-center">
		    <a href="/risTourist/users/forgotPassword">Zaboravljena lozinka?</a>
		</div>

        <div class="register-link">
            <p>Novi korisnik? <a href="/risTourist/users/registration">Registrujte se</a></p>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
