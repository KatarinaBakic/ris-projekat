<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Početna - Turistički Aranžmani</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

<style>

</style>

<link rel="stylesheet" type="text/css" href="../css/message.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light mb-4">
        <a class="navbar-brand font-weight-bold">Turistički Aranžmani</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a class="nav-link" href="/risTourist/message/newMessage">Nova poruka</a></li>
                <li class="nav-item"><a class="nav-link" href="/risTourist/tours/favourites">Omiljene destinacije</a></li>
                <li class="nav-item"><a class="nav-link" href="/risTourist/friend/list">Prijateljstva</a></li>
                <li class="nav-item"><a class="nav-link" href="/risTourist/users/userPage">Moj profil</a></li>
                <li class="nav-item"><a class="nav-link" href="/risTourist">Odjavi se</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <div class="row">
            <!-- Primljene poruke -->
            <div class="col-md-6">
                <h2>Primljene poruke</h2>
                <c:if test="${not empty receivedMessages}">
                    <div class="scrollable-div">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Pošiljalac</th>
                                    <th>Sadržaj</th>
                                    <th>Vreme slanja</th>
                                    <th>Opcije</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="message" items="${receivedMessages}">
                                    <tr>
                                        <td>${message.user2.firstName} ${message.user2.lastName}</td>
                                        <td>
	                                       <p><b>${message.title}</b></p>
	                                        <div>
							                    <!-- Skratite tekst na 50 karaktera -->
							                    <c:choose>
							                        <c:when test="${fn:length(message.content) > 50}">
							                            <span class="short-text">${fn:substring(message.content, 0, 50)}...</span>
							                            <span class="full-text d-none">${message.content}</span>
							                            <button type="button" class="btn btn-link btn-sm toggle-text">Prikaži više</button>
							                        </c:when>
							                        <c:otherwise>
							                            <span>${message.content}</span>
							                        </c:otherwise>
							                    </c:choose>
							                </div>
						                </td>
                                        <td>${message.timestamp}</td>
                                        <td>
                                            <form action="/risTourist/message/delete/${message.id}" method="post" style="display:inline;">
                                                <button type="submit" class="btn btn-danger btn-sm">Obriši</button>
                                            </form>
                                            <form action="/risTourist/message/reply" method="get" target="_blank" style="display:inline;">
                                                <input type="hidden" name="receiverId" value="${message.user2.id}" />
                                                <button type="submit" class="btn btn-primary btn-sm">Odgovori</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:if>
                <c:if test="${empty receivedMessages}">
                    <div class="alert alert-warning mt-4" role="alert">
                        Nema poruka za prikaz.
                    </div>
                </c:if>
            </div>

            <!-- Poslate poruke -->
            <div class="col-md-6">
                <h2>Poslate poruke</h2>
                <c:if test="${not empty sentMessages}">
                    <div class="scrollable-div">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Primaoc</th>
                                    <th>Sadržaj</th>
                                    <th>Vreme slanja</th>
                                    <th>Opcije</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="message" items="${sentMessages}">
                                    <tr>
                                        <td>${message.user1.firstName} ${message.user1.lastName}</td>
                                        <td> 
                                        	<p><b>${message.title}</b></p>
                                        	<div>
							                    <!-- Skratite tekst na 50 karaktera -->
							                    <c:choose>
							                        <c:when test="${fn:length(message.content) > 50}">
							                            <span class="short-text">${fn:substring(message.content, 0, 50)}...</span>
							                            <span class="full-text d-none">${message.content}</span>
							                            <button type="button" class="btn btn-link btn-sm toggle-text">Prikaži više</button>
							                        </c:when>
							                        <c:otherwise>
							                            <span>${message.content}</span>
							                        </c:otherwise>
							                    </c:choose>
							                </div>
                						</td>
                                        <td>${message.timestamp}</td>
                                        <td>
                                            <form action="/risTourist/message/delete/${message.id}" method="post" style="display:inline;">
                                                <button type="submit" class="btn btn-danger btn-sm">Obriši</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:if>
                <c:if test="${empty sentMessages}">
                    <div class="alert alert-warning mt-4" role="alert">
                        Nema poruka za prikaz.
                    </div>
                </c:if>
            </div>
        </div>
    </div>

</body>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Selektujemo sva dugmadi za prikazivanje više/da
        const toggleButtons = document.querySelectorAll(".toggle-text");

        toggleButtons.forEach(button => {
            button.addEventListener("click", function () {
                const shortText = this.previousElementSibling.previousElementSibling; // Skraćeni tekst
                const fullText = this.previousElementSibling; // Puni tekst

                if (shortText.classList.contains("d-none")) {
                    // Ako je skraćeni tekst skriven, prikazujemo puni tekst
                    shortText.classList.remove("d-none");
                    fullText.classList.add("d-none");
                    this.textContent = "Prikaži više"; // Tekst dugmeta postavljamo na "Prikaži više"
                } else {
                    // Ako je skraćeni tekst prikazan, skrivanje skraćenog i prikazivanje punog
                    shortText.classList.add("d-none");
                    fullText.classList.remove("d-none");
                    this.textContent = "Prikaži manje"; // Tekst dugmeta postavljamo na "Prikaži manje"
                }
            });
        });
    });
</script>


</html>
