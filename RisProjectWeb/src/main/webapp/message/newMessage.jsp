<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Početna - Turistički Aranžmani</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<style>
</style>

<link rel="stylesheet" type="text/css" href="../css/newMessage.css">
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand">Turistički Aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages">Poruke</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/tours/favourites">Omiljene destinacije</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list">Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/userPage?userId=${userId}">Moj profil</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist">Odjavi
						se</a></li>
			</ul>
		</div>
	</nav>

	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-12">
				<div class="card">
					<div class="card-header bg-primary text-white text-center">
						<h4>Pošaljite novu poruku</h4>
					</div>
					<div class="card-body">
						<form action="/risTourist/message/send" method="post">
							<!-- Primaoc (Recipient) -->
							<div class="form-group">
								<label for="recipient" class="form-label">Odaberite
									primaoca</label> <select class="form-control" id="recipient"
									name="recipientId" required>
									<option value="">Izaberite korisnika</option>
									<!-- c:forEach petlja za listanje primaoca -->
									<c:forEach var="recipient" items="${recipients}">
										<option value="${recipient.id}"
											<c:if test="${recipient.id == replyTo.id}">selected</c:if>>
											${recipient.firstName} ${recipient.lastName}</option>
									</c:forEach>
								</select>
							</div>

							<!-- Naslov -->
							<div class="form-group">
								<label for="content" class="form-label">Naslov</label> <input
									class="form-control" id="title" name="title"
									placeholder="Unesite naslov poruke" required />
							</div>

							<!-- Sadržaj -->
							<div class="form-group">
								<label for="content" class="form-label">Sadržaj poruke</label>
								<textarea class="form-control" id="content" name="content"
									rows="6" placeholder="Unesite sadržaj poruke" required></textarea>
							</div>

							<!-- Dugme za slanje -->
							<div class="text-center">
								<button type="submit" class="btn btn-success w-100">Pošalji
									poruku</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
