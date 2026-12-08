<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Nova poruka</title>

<!-- Bootstrap -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<!-- Font Awesome za ikonice -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<link rel="stylesheet" type="text/css" href="../css/newMessage.css">
</head>
<body class="d-flex flex-column min-vh-100">

	<!-- Navigacija -->
	<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm">
		<a class="navbar-brand font-weight" href="/risTourist/tours/availableDestinations">
			<i class="fas fa-map-marked-alt mr-2"></i>  Turistički Aranžmani
		</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link" href="/risTourist/message/messages" style="color: orange;">
					<i class="fas fa-inbox mr-1"></i> Poruke</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist/tours/favourites" style="color: green;">
					<i class="fas fa-heart mr-1"></i> Omiljene destinacije</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist/friend/list" style="color: blue;">
					<i class="fas fa-user-friends mr-1"></i> Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist/users/userPage?userId=${userId}" style="color: purple;">
					<i class="fas fa-user mr-1"></i> Moj profil</a></li>
				<li class="nav-item"><a class="nav-link text-danger" href="/risTourist"style="color: red;">
					<i class="fas fa-sign-out-alt mr-1"></i> Odjavi se</a></li>
			</ul>
		</div>
	</nav>

	<!-- Glavni sadržaj -->
	<div class="container flex-grow-1 d-flex justify-content-center align-items-center">
		<div class="card w-100">
			<div class="card-header bg-primary text-white text-center">
				<h4 class="mb-0"><i class="fas fa-paper-plane mr-2"></i>Pošaljite novu poruku</h4>
			</div>
			<div class="card-body">

				<!-- Alert poruke -->
				<c:if test="${not empty successMessage}">
					<div class="alert alert-success alert-dismissible fade show" role="alert">
						<i class="fas fa-check-circle mr-2"></i> ${successMessage}
						<button type="button" class="close" data-dismiss="alert" aria-label="Close">
							<span aria-hidden="true">&times;</span>
						</button>
					</div>
				</c:if>

				<c:if test="${not empty errorMessage}">
					<div class="alert alert-danger alert-dismissible fade show" role="alert">
						<i class="fas fa-exclamation-triangle mr-2"></i> ${errorMessage}
						<button type="button" class="close" data-dismiss="alert" aria-label="Close">
							<span aria-hidden="true">&times;</span>
						</button>
					</div>
				</c:if>

				<form action="/risTourist/message/send" method="post">
					
					<!-- Primaoc -->
					<div class="form-group">
						<label for="recipient" class="font-weight-bold">Odaberite primaoca</label>
						<select class="form-control" id="recipient" name="recipientId" required>
							<option value="">-- Izaberite korisnika --</option>
							<c:forEach var="recipient" items="${recipients}">
								<option value="${recipient.id}" 
									<c:if test="${recipient.id == replyTo.id}">selected</c:if>>
									${recipient.firstName} ${recipient.lastName}
								</option>
							</c:forEach>
						</select>
					</div>

					<!-- Naslov -->
					<div class="form-group">
						<label for="title" class="font-weight-bold">Naslov</label>
						<input type="text" class="form-control" id="title" name="title"
							placeholder="Unesite naslov poruke" maxlength="100" value = "${messageTitle}" required />
					</div>

					<!-- Sadržaj -->
					<div class="form-group">
						<label for="content" class="font-weight-bold">Sadržaj poruke</label>
						<textarea class="form-control" id="content" name="content" rows="6"
							placeholder="Unesite sadržaj poruke" required></textarea>
					</div>

					<!-- Dugmad -->
					<div class="d-flex justify-content-between">
						<a href="/risTourist/message/messages" class="btn btn-outline-secondary">
							<i class="fas fa-arrow-left mr-1"></i> Nazad
						</a>
						<button type="submit" class="btn btn-success">
							<i class="fas fa-paper-plane mr-1"></i> Pošalji poruku
						</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	

	<!-- Bootstrap JS za zatvaranje alerta -->
	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

<footer class="bg-light text-center text-muted py-3 mt-auto">
		&copy; 2025 Turistički Aranžmani
	</footer>
</body>
</html>
