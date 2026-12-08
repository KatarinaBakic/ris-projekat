<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Poruke - Turistički Aranžmani</title>

<!-- Bootstrap -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<!-- Font Awesome za ikonice -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<link rel="stylesheet" type="text/css" href="../css/message.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <!-- Navigacija -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm mb-4">
        <a class="navbar-brand font-weight" href="/risTourist/tours/availableDestinations"> <i class="fas fa-map-marked-alt mr-2"></i> Turistički Aranžmani</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a class="nav-link" href="/risTourist/message/newMessage"  style="color: orange;"><i class="fas fa-inbox mr-1"></i>Nova poruka</a></li>
                <li class="nav-item"><a class="nav-link" href="/risTourist/tours/favourites"  style="color: green;"> <i class="fas fa-heart mr-1"></i>Omiljene destinacije</a></li>
                <li class="nav-item"><a class="nav-link" href="/risTourist/friend/list"  style="color: blue;"><i class="fas fa-user-friends mr-1"></i>Prijateljstva</a></li>
                <li class="nav-item"><a class="nav-link" href="/risTourist/users/userPage" style="color: purple;"><i class="fas fa-user mr-1"></i>Moj profil</a></li>
                <li class="nav-item"><a class="nav-link text-danger" href="/risTourist"  style="color: red;"><i class="fas fa-sign-out-alt mr-1"></i>Odjavi se</a></li>
            </ul>
        </div>
    </nav>

    <!-- Glavni sadržaj -->
    <div class="container flex-grow-1">
        <div class="row">
            <!-- Primljene poruke -->
            <div class="col-md-6 mb-4">
                <div class="card shadow-sm rounded-3 h-100">
                    <div class="card-header bg-primary text-white text-center">
                        <h4 class="mb-0">Primljene poruke</h4>
                    </div>
                    <div class="card-body p-0">
                        <c:if test="${not empty receivedMessages}">
                            <div class="scrollable-div">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="thead-light">
                                        <tr>
                                            <th>Pošiljalac</th>
                                            <th>Sadržaj</th>
                                            <th>Vreme</th>
                                            <th class="text-center">Opcije</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="message" items="${receivedMessages}">
                                            <tr>
                                                <td><strong>${message.user2.firstName} ${message.user2.lastName}</strong></td>
                                                <td>
                                                    <b>${message.title}</b><br>
                                                    <c:choose>
                                                        <c:when test="${fn:length(message.content) > 50}">
                                                            <span class="short-text text-muted">${fn:substring(message.content, 0, 50)}...</span>
                                                            <span class="full-text d-none">${message.content}</span>
                                                            <button type="button" class="btn btn-link btn-sm p-0 toggle-text">Prikaži više</button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span>${message.content}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="small text-muted">${message.timestamp}</td>
                                                <td class="text-center">
                                                    <form action="/risTourist/message/delete/${message.id}" method="post" class="d-inline">
                                                        <button type="submit" class="btn btn-sm btn-danger">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                    <form action="/risTourist/message/reply" method="get" target="_blank" class="d-inline">
                                                        <input type="hidden" name="receiverId" value="${message.user2.id}" />
                                                        <input type="hidden" name="title" value="${message.title}" />
                                                        <button type="submit" class="btn btn-sm btn-primary">
                                                            <i class="fas fa-reply"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:if>
                        <c:if test="${empty receivedMessages}">
                            <div class="alert alert-warning m-3" role="alert">
                                Nema poruka za prikaz.
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>

            <!-- Poslate poruke -->
            <div class="col-md-6 mb-4">
                <div class="card shadow-sm rounded-3 h-100">
                    <div class="card-header bg-success text-white text-center">
                        <h4 class="mb-0">Poslate poruke</h4>
                    </div>
                    <div class="card-body p-0">
                        <c:if test="${not empty sentMessages}">
                            <div class="scrollable-div">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="thead-light">
                                        <tr>
                                            <th>Primaoc</th>
                                            <th>Sadržaj</th>
                                            <th>Vreme</th>
                                            <th class="text-center">Opcije</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="message" items="${sentMessages}">
                                            <tr>
                                                <td><strong>${message.user1.firstName} ${message.user1.lastName}</strong></td>
                                                <td>
                                                    <b>${message.title}</b><br>
                                                    <c:choose>
                                                        <c:when test="${fn:length(message.content) > 50}">
                                                            <span class="short-text text-muted">${fn:substring(message.content, 0, 50)}...</span>
                                                            <span class="full-text d-none">${message.content}</span>
                                                            <button type="button" class="btn btn-link btn-sm p-0 toggle-text">Prikaži više</button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span>${message.content}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="small text-muted">${message.timestamp}</td>
                                                <td class="text-center">
                                                    <form action="/risTourist/message/delete/${message.id}" method="post" class="d-inline">
                                                        <button type="submit" class="btn btn-sm btn-danger">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:if>
                        <c:if test="${empty sentMessages}">
                            <div class="alert alert-warning m-3" role="alert">
                                Nema poruka za prikaz.
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer koji je uvek pri dnu -->
    <footer class="bg-light text-center text-muted py-3 mt-auto">
        &copy; 2025 Turistički Aranžmani
    </footer>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        const toggleButtons = document.querySelectorAll(".toggle-text");
        toggleButtons.forEach(button => {
            button.addEventListener("click", function () {
                const shortText = this.previousElementSibling.previousElementSibling;
                const fullText = this.previousElementSibling;
                if (shortText.classList.contains("d-none")) {
                    shortText.classList.remove("d-none");
                    fullText.classList.add("d-none");
                    this.textContent = "Prikaži više";
                } else {
                    shortText.classList.add("d-none");
                    fullText.classList.remove("d-none");
                    this.textContent = "Prikaži manje";
                }
            });
        });
    });
</script>

</body>
</html>
