<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Zaboravljena lozinka | Turistički Aranžmani</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome za ikonice -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="../css/login.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand font-weight ml-3" href="/risTourist/">
            <i class="fas fa-map-marked-alt mr-2"></i>Turistički Aranžmani
        </a>
    </nav>

    <div class="login-container">
        <h2 class="text-center mb-4">Zaboravljena lozinka</h2>

        <form action="/risTourist/users/forgotPassword" method="post">
            <div class="form-group">
                <input type="email" class="form-control" id="email" name="email"
                       placeholder="Unesite email" required>
            </div>
            <button type="submit" class="btn btn-outline-primary btn-block">
                Pošalji link za reset lozinke
            </button>

            <c:if test="${not empty message}">
                <div class="alert alert-info mt-3">${message}</div>
            </c:if>
            <c:if test="${not empty errormessage}">
                <div class="alert alert-danger mt-3">${errormessage}</div>
            </c:if>
        </form>

        <div class="text-center mt-3">
            <a href="/risTourist/users/login">Nazad na prijavu</a>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
