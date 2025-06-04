<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Omiljene destinacije</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">



<style>

/* Jednake visine kartica */
.equal-height-card {
	display: flex;
	flex-direction: column;
	height: 100%;
}

/* Opis aranžmana sa skrol barom */
.description-scroll {
	max-height: 150px;
	/* Ovaj broj možeš prilagoditi u zavisnosti od željenog prostora */
	overflow-y: auto;
	margin-bottom: 10px;
}

.filter-section {
	margin-bottom: 20px;
}

.destination-card {
	margin-top: 10px;
}

.favorite-button {
	background-color: transparent;
	border: none;
	padding: 0;
	margin-left: 10px; /* Razmak između dugmeta i srca */
	position: relative;
	top: 4px; /* Ručno pomeranje srca prema dole */
	font-size: 20px; /* Prilagodite veličinu srca ako je potrebno */
}

.d-flex {
	align-items: center; /* Vertikalno centriranje unutar kontejnera */
}

.btn {
	height: 38px; /* Visina dugmeta */ .
	btn: hover{
    background-color: #138496; /* Tamnija nijansa na hover */
}

<!--
FILTER I LINKOVI ZA IZVESTAJ -->.filter-section {
	background-color: #f8f9fa; /* Svetla pozadina za odvajanje filtera */
	padding: 20px;
	border-radius: 8px;
}

.content-section {
	padding: 20px;
}

.image-container {
	display: flex;
	justify-content: center;
	align-items: center;
	height: auto;
}
</style>

<link rel="stylesheet" type="text/css" href="../css/review.css">

<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script
	src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<!-- link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"-->


</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand">Turistički Aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages">Poruke</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list">Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/userPage?userId=${userId}">Moj profil</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist">Odjavi
						se</a></li>
			</ul>
		</div>
	</nav>

	<div class="container mt-4">
		<h2>Omiljene destinacije</h2>

		<!-- Sekcija za filtriranje po kategoriji -->
		<div class="container mt-4">
			<!-- Glavna sekcija podeljena u dva dela -->
			<div class="row">
				<!-- Leva strana: Filtriranje -->
				<div class="col-md-8 filter-section">
					<form action="/risTourist/tours/favourites" method="GET">
						<div class="form-group mb-3">
							<label for="category" class="form-label">Filtriraj po
								kategoriji:</label> <select class="form-control" id="category"
								name="idCategory">
								<option value="">Sve kategorije</option>
								<c:forEach var="cat" items="${categories}">
									<option value="${cat.id}"
										${cat.id == categoryId ? 'selected' : ''}>
										${cat.name}</option>
								</c:forEach>
							</select>
						</div>
						<button type="submit" class="btn btn-primary w-100">Filtriraj</button>
					</form>
				</div>

				<!-- Desna strana: Sadržaj kartica -->
				<div class="col-md-4 content-section">
					<div class="card-body" style="text-align: right;">
						<a
							href="/risTourist/reports/reportForReviews/${userId}?idCategory=${categoryId}"
							class="d-block mb-2"> Preuzmi izveštaj sa recenzijama </a> <a
							href="/risTourist/reports/favoriteDestinations/${userId}?idCategory=${categoryId}"
							class="d-block"> Preuzmi spisak omiljenih destinacija </a> <a
							href="/risTourist/api/email/reportForReviews/${userId}?idCategory=${categoryId}"
							class="d-block mb-2"> Posalji izveštaj sa recenzijama na
							email</a> <a
							href="/risTourist/api/email/favoriteDestinations/${userId}?idCategory=${categoryId}"
							class="d-block"> Posalji spisak omiljenih destinacija na
							email</a>
					</div>
				</div>
			</div>
		</div>

		<c:if test="${not empty successMessageResponse}">
			<div class="alert alert-success mt-3">${successMessageResponse}</div>
		</c:if>
		<!-- Poruka o grešci -->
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

								<!-- Lista slika -->
								<div class="image-container">
									<c:if test="${not empty packageTour.tourpackageimages}">
										<img src="${packageTour.tourpackageimages[0].imageUrl}"
											alt="${packageTour.tourpackageimages[0].imageUrl}"
											class="image-thumbnail"
											style="max-width: 100%; height: auto; cursor: pointer;"
											data-toggle="modal" data-target="#imageModal_2"
											onclick="openModal(${packageTour.id})" />
									</c:if>
								</div>

								<div id="imageModal_2" class="modal fade" tabindex="-1"
									role="dialog">
									<div class="modal-dialog" role="document">
										<div class="modal-content">
											<div class="modal-header">
												<button type="button" class="close" data-dismiss="modal"
													aria-label="Close">
													<span aria-hidden="true">&times;</span>
												</button>
												<h5 class="modal-title">Slika</h5>
											</div>
											<div class="modal-body">
												<img id="modalImage_2" src="" alt="Slika"
													style="width: 100%; height: auto;" />
											</div>
											<!-- 
										            <div class="modal-footer">
										                <button id="prevImage_2" class="btn btn-secondary">Prethodna</button>
										                <button id="nextImage_2" class="btn btn-primary">Sledeća</button>
										            </div>
										            
										             -->
										</div>
									</div>
								</div>

								<!-- Opis aranžmana sa skrolom -->
								<p class="card-text description-scroll">${packageTour.description}</p>

								<p>
									<strong>Cena: </strong>${packageTour.price} EUR
								</p>

								<!-- Flexbox za "Detalji" dugme i ikonu srca -->
								<div class="d-flex align-items-center mb-3">
									<a href="javascript:void(0)" class="btn btn-info"
										onclick="loadTourPackageDetails(${packageTour.id})">Detalji</a>
									<form action="/risTourist/tours/removeDestinationFromFavorites"
										method="POST" class="favorite-button">
										<input type="hidden" name="destinationId"
											value="${packageTour.id}">
										<button type="submit" class="favorite-button">
											<i class="fa fa-heart"
												style="font-size: 20px; ${userFavoriteDestinations.contains(packageTour.id) ? 'color: red;' : 'color: pink;'}"></i>
										</button>
									</form>
								</div>

								<!-- Ocena i recenzija -->
								<form
									action="/risTourist/tours/favourites?ptId=${packageTour.id}"
									method="post">
									<input type="hidden" name="tourPackageId"
										value="${packageTour.id}"> <label for="rating">Ocena:</label><br>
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

									<label for="review">Recenzija:</label><br>
									<textarea id="review" name="review" rows="2"></textarea>
									<br> <input type="submit"
										value="Pošaljite recenziju i ocenu"
										class="btn btn-primary mt-3">
								</form>
							</div>
						</div>
					</div>
				</c:forEach>
			</div>
		</c:if>

		<!-- Poruka ako nema dostupnih aranžmana -->
		<c:if test="${empty favoriteTourpackages}">
			<p class="text-muted">Trenutno nema dostupnih aranžmana.</p>
		</c:if>
	</div>

	<!-- Modal sa statičkim podacima -->
	<div class="modal fade" id="favoriteTourPackageModal" tabindex="-1"
		role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLabel">Detalji paketa</h5>
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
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


	<script>
	
	  // Funkcija za učitavanje detalja o aranžmanu putem AJAX-a
	function loadTourPackageDetails(packageTourId) {
    // Napravite AJAX zahtev ka serveru
    fetch('/risTourist/tours/tourPackageDetails?packageTourId=' + packageTourId)
        .then(response => {
            if (!response.ok) {
                console.error('Network response was not ok');
                throw new Error('Network response was not ok');
            }
            return response.json();
        })
        .then(data => {
            console.log('Data1:', data);

            if (data) {
                // Dobijanje modalnog tela
                const detailsElement = document.getElementById('favoriteTourPackageDetails');
                if (detailsElement) {
                    // Čišćenje prethodnog sadržaja
                    detailsElement.innerHTML = '';

                    // Dodavanje naslova
                    const titleElement = document.createElement('h4');
                    titleElement.textContent = data.title;
                    detailsElement.appendChild(titleElement);

                    // Dodavanje opisa
                    const descriptionElement = document.createElement('p');
                    descriptionElement.innerHTML = '<strong>Opis: </strong> ' + data.description;
                    detailsElement.appendChild(descriptionElement);

                    // Dodavanje cene
                    const priceElement = document.createElement('p');
                    priceElement.innerHTML = '<strong>Cena: </strong> ' + data.price.toFixed(2) + ' EUR';
                    detailsElement.appendChild(priceElement);
                }
                
                // Otvori modal 
                $('#favoriteTourPackageModal').modal('show');
            }
        })
        .catch(error => {
            console.error('Greška prilikom učitavanja podataka:', error);
        });
}
	$(document).ready(function() {
	    // Inicijalizujte slike
	    var images = [];
	    $('.image-thumbnail').each(function() {
	        images.push($(this).attr('src'));
	    });
	    
	    console.log(images);

	    // Kada se modal otvori
	    $('#imageModal_2').on('show.bs.modal', function(event) {
	        var image = $(event.relatedTarget).attr('src'); // Uzimamo izvor slike koja je kliknuta
	        var currentIndex = images.indexOf(image);
	        
	        // Postavite prvu sliku u modal
	        $('#modalImage_2').attr('src', image);

	        // Promenite sliku na prethodnu
	        $('#prevImage_2').click(function() {
	            if (currentIndex > 0) {
	                currentIndex--;
	                $('#modalImage_2').attr('src', images[currentIndex]);
	            }
	        });

	        // Promenite sliku na sledeću
	        $('#nextImage_2').click(function() {
	            if (currentIndex < images.length - 1) {
	                currentIndex++;
	                $('#modalImage_2').attr('src', images[currentIndex]);
	            }
	        });
	    });
	});


	</script>

</body>
</html>
