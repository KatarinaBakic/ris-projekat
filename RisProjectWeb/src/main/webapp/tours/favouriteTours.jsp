<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Omiljene destinacije</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<link rel="stylesheet" type="text/css" href="../css/favouriteTours.css">
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand" href="/risTourist/tours/availableDestinations"><i
			class="fas fa-map-marked-alt mr-2"></i> Turistički Aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages" style="color: orange;"><i
						class="fas fa-inbox mr-1"></i>Poruke</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list" style="color: blue;"><i
						class="fas fa-user-friends mr-1"></i>Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/userPage?userId=${userId}"
					style="color: purple;"><i class="fas fa-user mr-1"></i>Moj
						profil</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist"
					style="color: red;"><i class="fas fa-sign-out-alt mr-1"></i>Odjavi
						se</a></li>
			</ul>
		</div>
	</nav>

	<div class="container mt-4">
		<h2>Omiljene destinacije</h2>

		<!-- Filtriranje i linkovi -->
		<div class="row mt-4">
			<div class="col-md-8 filter-section">
				<form action="/risTourist/tours/favourites" method="GET">
					<div class="form-group mb-3">
						<label for="category">Izaberite kategoriju</label> <select
							class="form-control" id="category" name="idCategory">
							<option value="">Sve kategorije</option>
							<c:forEach var="cat" items="${categories}">
								<option value="${cat.id}"
									${cat.id == categoryId ? 'selected' : ''}>${cat.name}</option>
							</c:forEach>
						</select>
					</div>
					<button type="submit" class="btn btn-outline-primary w-100 mt-2 ">Prikaži
						omiljene destinacije</button>
				</form>
			</div>
			<div class="col-md-4 content-section text-right">
				<a
					href="/risTourist/reports/reportForReviews/${userId}?idCategory=${categoryId}"
					class="d-block mb-2">Preuzmi izveštaj sa recenzijama</a> <a
					href="/risTourist/reports/favoriteDestinations/${userId}?idCategory=${categoryId}"
					class="d-block mb-2">Preuzmi spisak omiljenih destinacija</a> <a
					href="/risTourist/api/email/reportForReviews/${userId}?idCategory=${categoryId}"
					class="d-block mb-2">Pošalji izveštaj sa recenzijama na email</a> <a
					href="/risTourist/api/email/favoriteDestinations/${userId}?idCategory=${categoryId}"
					class="d-block">Pošalji spisak omiljenih destinacija na email</a>
			</div>
		</div>

		<!-- Poruke o uspehu / grešci -->
		<c:if test="${not empty successMessageResponse}">
			<div class="alert alert-success mt-3">${successMessageResponse}</div>
		</c:if>
		<c:if test="${not empty errorMessageResponse}">
			<div class="alert alert-danger mt-3">${errorMessageResponse}</div>
		</c:if>

		<!-- Prikaz aranžmana -->
		<c:if test="${not empty favoriteTourpackages}">
			<div class="row mt-4">
				<c:forEach var="packageTour" items="${favoriteTourpackages}">
					<div class="col-md-6 mb-4">
						<div class="card equal-height-card">
							<div class="card-body">
								<h5 class="card-title">${packageTour.title}</h5>
								<div class="image-container">
									<c:if test="${not empty packageTour.tourpackageimages}">
										<img src="${packageTour.tourpackageimages[0].imageUrl}"
											alt="Slika aranžmana" class="img-fluid"
											style="cursor: pointer;"
											onclick="loadTourPackageDetails(${packageTour.id})">
									</c:if>
								</div>
								</br>
								<!-- Prosečna ocena -->
								<c:set var="avg" value="${avgRatings[packageTour.id]}" />
								<div class="rating mb-2">
									<c:forEach begin="1" end="5" var="i">
										<c:choose>
											<c:when test="${avg != null and i <= avg}">
												<i class="fa fa-star filled" style="color: gold;"></i>
											</c:when>
											<c:otherwise>
												<i class="fa fa-star" style="color: lightgray;"></i>
											</c:otherwise>
										</c:choose>
									</c:forEach>
									<c:if test="${avg != null}">
										<span class="avg-number">(<fmt:formatNumber
												value="${avg}" type="number" minFractionDigits="1"
												maxFractionDigits="1" />)
										</span>
									</c:if>
								</div>

								<p class="card-text description-scroll">${packageTour.description}</p>
								<p>
									<strong>Cena od </strong>${packageTour.price} EUR
								</p>

								<div class="icon-row">
									<a href="javascript:void(0)"
										onclick="loadTourPackageDetails(${packageTour.id})"
										class="icon-link"> <i class="fa-solid fa-circle-info"></i>
									</a>
									<form action="/risTourist/tours/removeDestinationFromFavorites"
										method="POST" class="favorite-form">
										<input type="hidden" name="destinationId"
											value="${packageTour.id}">
										<button type="submit" class="icon-btn">
											<i
												class="fa fa-heart ${userFavoriteDestinations.contains(packageTour.id) ? 'text-danger' : 'text-pink'}"></i>
										</button>
									</form>
								</div>
								<form
									action="/risTourist/tours/favourites?ptId=${packageTour.id}"
									method="post">
									<input type="hidden" name="tourPackageId"
										value="${packageTour.id}"> <label>Ocena:</label>
									<div class="star-rating">
										<input type="radio" id="star5_${packageTour.id}" name="rating"
											value="5" /> <label for="star5_${packageTour.id}">&#9733;</label>
										<input type="radio" id="star4_${packageTour.id}" name="rating"
											value="4" /> <label for="star4_${packageTour.id}">&#9733;</label>
										<input type="radio" id="star3_${packageTour.id}" name="rating"
											value="3" /> <label for="star3_${packageTour.id}">&#9733;</label>
										<input type="radio" id="star2_${packageTour.id}" name="rating"
											value="2" /> <label for="star2_${packageTour.id}">&#9733;</label>
										<input type="radio" id="star1_${packageTour.id}" name="rating"
											value="1" /> <label for="star1_${packageTour.id}">&#9733;</label>
									</div>
									<label for="review">Recenzija:</label>
									<textarea id="review" name="review" rows="2"
										class="form-control mb-2"></textarea>
									<c:if
										test="${not empty errorMessageReview and errorPackageId == packageTour.id}">
										<div class="alert alert-danger mt-2">${errorMessageReview}</div>
									</c:if>

									<input type="submit" value="Pošaljite recenziju i ocenu"
										class="btn btn-outline-primary mt-1">
								</form>
							</div>
						</div>
					</div>
				</c:forEach>
			</div>
		</c:if>

		<c:if test="${empty favoriteTourpackages}">
			<p class="text-center-message">Trenutno nema dostupnih aranžmana.</p>
		</c:if>
	</div>

	<!-- Modal za detalje -->
	<div class="modal fade" id="favoriteTourPackageModal" tabindex="-1"
		role="dialog">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title">Detalji paketa</h5>
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Zatvori">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body" id="favoriteTourPackageDetails"
					style="max-height: 400px; overflow-y: auto;"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-dismiss="modal">Zatvori</button>
				</div>
			</div>
		</div>
	</div>

	<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
	<script
		src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

	<script>
function loadTourPackageDetails(packageTourId) {
    fetch('/risTourist/tours/tourPackageDetails?packageTourId=' + packageTourId)
        .then(response => response.json())
        .then(data => {
            const detailsElement = document.getElementById('favoriteTourPackageDetails');
            detailsElement.innerHTML = '';
            const titleElement = document.createElement('h4');
            titleElement.textContent = data.title;
            detailsElement.appendChild(titleElement);
            const descriptionElement = document.createElement('p');
            descriptionElement.innerHTML = '<strong>Opis:</strong> ' + data.description;
            detailsElement.appendChild(descriptionElement);
            const priceElement = document.createElement('p');
            priceElement.innerHTML = '<strong>Cena od </strong> ' + data.price.toFixed(2) + ' EUR';
            detailsElement.appendChild(priceElement);
            $('#favoriteTourPackageModal').modal('show');
        })
        .catch(error => console.error('Greška prilikom učitavanja podataka:', error));
}
</script>

	<footer class="bg-light text-center text-muted py-3 mt-auto">
		&copy; 2025 Turistički Aranžmani </footer>
</body>
</html>
