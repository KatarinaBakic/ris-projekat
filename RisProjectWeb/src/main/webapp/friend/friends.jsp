<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prijateljstva korisnika</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .scrollable-card {
            max-height: 300px;
            overflow-y: auto;
        }
        .card-title {
            margin-bottom: 0;
        }
        .table-container {
            margin-top: 10px;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <a class="navbar-brand">Turistički Aranžmani</a>
    <div class="collapse navbar-collapse">
        <ul class="navbar-nav ml-auto">
            <li class="nav-item"><a class="nav-link" href="/risTourist/message/messages">Poruke</a></li>
            <li class="nav-item"><a class="nav-link" href="/risTourist/tours/favourites">Omiljene destinacije</a></li>
            <li class="nav-item"><a class="nav-link" href="/risTourist/users/userPage">Moj profil</a></li>
            <li class="nav-item"><a class="nav-link" href="/risTourist">Odjavi se</a></li>
        </ul>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="text-center">Prijateljstvo korisnika: ${user.firstName} ${user.lastName}</h2>
    </br></br></br></br>
    <div class="row">
        <!-- Centralni deo: Forma za slanje zahteva i spisak prijatelja -->
        <div class="col-md-6">
            <!-- Forma za slanje zahteva -->
            <div class="card mb-4">
                <div class="card-body">
                    <h4 class="card-title">Pošalji prijateljski zahtev</h4>
                    <c:choose>
                        <c:when test="${not empty availableUsers}">
                            <form action="/risTourist/friend/send-request" method="POST">
                                <div class="form-group">
                                    <label for="receiverId">Izaberite korisnika:</label>
                                    <select class="form-control" id="receiverId" name="receiverId">
                                        <c:forEach var="aUser" items="${availableUsers}">
                                            <option value="${aUser.id}">${aUser.firstName} ${aUser.lastName} (${aUser.username})</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <input type="hidden" name="senderId" value="${user.id}">
                                <button type="submit" class="btn btn-primary btn-block">Pošalji zahtev</button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <p class="text-muted">Nema dostupnih korisnika za slanje zahteva.</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            
            <!-- Lista prijatelja -->
            <div class="card">
                <div class="card-body">
                    <h4 class="card-title">Vaši prijatelji</h4>
                    <div class="table-container scrollable-card">
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th>Korisničko ime</th>
                                    <th>Ime i prezime</th>
                                    <th>Opcija</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="friend" items="${friends}">
                                    <tr>
                                        <td>${friend.username}</td>
                                        <td>${friend.firstName} ${friend.lastName}</td>
                                        <td><a href="/risTourist/friend/remove?friendId=${friend.id}" class="btn btn-danger btn-sm">Ukloni</a></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Desni deo: Poslati i primljeni zahtevi -->
        <div class="col-md-6">
            <div class="card mb-4">
                <div class="card-body">
                    <h4 class="card-title">Poslati zahtevi za prijateljstvo</h4>
                    <div class="table-container scrollable-card">
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th>Korisničko ime</th>
                                    <th>Ime i prezime</th>
                                    <th>Opcija</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="request" items="${sentRequests}">
                                    <tr>
                                        <td>${request.user2.username}</td>
                                        <td>${request.user2.firstName} ${request.user2.lastName}</td>
                                        <td>
                                            <form action="/risTourist/friend/reject" method="POST" style="display: inline;">
                                                <input type="hidden" name="requestId" value="${request.id}" />
                                                <button type="submit" class="btn btn-danger btn-sm">Otkaži</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-body">
                    <h4 class="card-title">Zahtevi za prijateljstvo na čekanju</h4>
                    <div class="table-container scrollable-card">
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th>Korisničko ime</th>
                                    <th>Ime i prezime</th>
                                    <th>Opcije</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="recReq" items="${receivedRequests}">
                                    <tr>
                                        <td>${recReq.user1.username}</td>
                                        <td>${recReq.user1.firstName} ${recReq.user1.lastName}</td>
                                        <td>
                                            <form action="/risTourist/friend/accept" method="POST" style="display: inline;">
                                                <input type="hidden" name="requestId" value="${recReq.id}" />
                                                <button type="submit" class="btn btn-success btn-sm">Prihvati</button>
                                            </form>
                                            <form action="/risTourist/friend/reject" method="POST" style="display: inline;">
                                                <input type="hidden" name="requestId" value="${recReq.id}" />
                                                <button type="submit" class="btn btn-danger btn-sm">Odbij</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
