<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Prijateljstva korisnika</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/friends.css">
</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm">
		<a class="navbar-brand" href="/risTourist/tours/availableDestinations"><i class="fas fa-map-marked-alt mr-2"></i>
			Turistički aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages" style="color: orange;"><i
						class="fas fa-inbox mr-1"></i> Poruke</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/tours/favourites" style="color: green;"><i
						class="fas fa-heart mr-1"></i> Omiljene destinacije</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/userPage" style="color: purple;"><i class="fas fa-user mr-1"></i>
						Moj profil</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist" style="color: red;"><i
						class="fas fa-sign-out-alt mr-1"></i> Odjavi se</a></li>
			</ul>
		</div>
	</nav>

	<div class="container mt-4">
		<h2 class="text-center mb-4">Prijateljstvo korisnika:
			${user.firstName} ${user.lastName}</h2>

		<div class="row">
			<!-- LEVI DEO: Forma i prijatelji -->
			<div class="col-md-6">
				<!-- Slanje prijateljskog zahteva -->
				<div class="card"  style=" height: 260px;">
					<div class="card-header bg-primary text-white">Pošalji
						prijateljski zahtev</div>
					<div class="card-body">
						<c:choose>
							<c:when test="${not empty availableUsers}">
								<form action="/risTourist/friend/send-request" method="POST">
									<div class="form-group">
										<label for="receiverId">Izaberite korisnika:</label> <select
											class="form-control" id="receiverId" name="receiverId"
											required>
											<c:forEach var="aUser" items="${availableUsers}">
												<option value="${aUser.id}">${aUser.firstName}
													${aUser.lastName} (${aUser.username})</option>
											</c:forEach>
										</select>
									</div>
									<input type="hidden" name="senderId" value="${user.id}">
									<button type="submit" class="btn btn-primary btn-block">Pošalji
										zahtev</button>
								</form>
							</c:when>
							<c:otherwise>
								<div class="d-flex justify-content-center align-items-center"
									style="height: 100px;">
									<span class="text-muted font-italic">Nema dostupnih
										korisnika za slanje zahteva.</span>
								</div>
							</c:otherwise>
						</c:choose>
					</div>
				</div>

				<!-- Lista prijatelja -->
				<div class="card">
					<div class="card-header bg-success text-white">Vaši
						prijatelji</div>

					<c:choose>
						<c:when test="${not empty friends}">
							<div class="card-body table-container">
								<table class="table table-bordered table-striped mb-0">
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
												<td>${friend.firstName}${friend.lastName}</td>
												<td><a
													href="/risTourist/friend/remove?friendId=${friend.id}"
													class="btn btn-danger btn-sm">Ukloni</a></td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>

						</c:when>
						<c:otherwise>
							<div class="d-flex justify-content-center align-items-center"
								style="height: 100px;">
								<span class="text-muted font-italic">Nemate prijatelja.</span>
							</div>
						</c:otherwise>
					</c:choose>
				</div>
			</div>

			<!-- DESNI DEO: Poslati i primljeni zahtevi -->
			<div class="col-md-6">
				<!-- Poslati zahtevi -->
				<div class="card"  style=" height: 260px;">

					<div class="card-header bg-warning text-white">Poslati
						zahtevi za prijateljstvo</div>
					<c:choose>
						<c:when test="${not empty sentRequests}">

							<div class="card-body table-container">
								<table class="table table-bordered table-striped mb-0">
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
												<td>${request.user2.firstName}
													${request.user2.lastName}</td>
												<td>
													<form action="/risTourist/friend/reject" method="POST"
														style="display: inline;">
														<input type="hidden" name="requestId"
															value="${request.id}" />
														<button type="submit" class="btn btn-danger btn-sm">Otkaži</button>
													</form>
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</c:when>
						<c:otherwise>
							<div class="d-flex justify-content-center align-items-center"
								style="height: 100px;">
								<span class="text-muted font-italic">Nema poslatih
									zahteva.</span>
							</div>
						</c:otherwise>
					</c:choose>
				</div>

				<!-- Primljeni zahtevi -->
				<div class="card">
					<div class="card-header bg-info text-white">Zahtevi na
						čekanju</div>
					<c:choose>
						<c:when test="${not empty receivedRequests}">
							<div class="card-body table-container">
								<table class="table table-bordered table-striped mb-0">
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
												<td>${recReq.user1.firstName}${recReq.user1.lastName}</td>
												<td>
													<form action="/risTourist/friend/accept" method="POST"
														style="display: inline;">
														<input type="hidden" name="requestId" value="${recReq.id}" />
														<button type="submit" class="btn btn-success btn-sm">Prihvati</button>
													</form>
													<form action="/risTourist/friend/reject" method="POST"
														style="display: inline;">
														<input type="hidden" name="requestId" value="${recReq.id}" />
														<button type="submit" class="btn btn-danger btn-sm">Odbij</button>
													</form>
												</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</c:when>
						<c:otherwise>
							<div class="d-flex justify-content-center align-items-center"
								style="height: 100px;">
								<span class="text-muted font-italic">Nema zahteva na
									čekanju.</span>
							</div>
						</c:otherwise>
					</c:choose>
				</div>
			</div>
		</div>
	</div>

	<footer class="bg-light text-center text-muted py-3 mt-auto">
		&copy; 2025 Turistički Aranžmani </footer>

	<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
	<script
		src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
