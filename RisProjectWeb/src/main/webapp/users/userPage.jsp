<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Početna - Turistički Aranžmani</title>


<style>

/* Skrol za opis destinacije */
.tour-package-card .card-text {
	max-height: 120px; /* Postavi maksimalnu visinu za opis */
	overflow-y: auto; /* Omogućava skrolovanje ako sadržaj pređe visinu */
	padding-right: 10px;
	/* Dodaje malo prostora sa desne strane za skrol bar */
	margin-bottom: 10px; /* Razmak ispod opisa */
}

/* Jednake visine kartica sa destinacijama */
.tour-package-card {
	height: 100%; /* Omogućava karticama da rastu u visinu */
}

.tour-package-card .card-body {
	display: flex;
	flex-direction: column;
	height: 100%; /* Kartica se isteže da popuni prostor */
}

.tour-package-card .card-body .card-text {
	flex-grow: 1; /* Omogućava da opis zauzme preostali prostor */
}
/*----------------------------------------------*/
.favorite-button {
	background-color: transparent;
	border: none;
	padding: 0;
	margin-left: 10px; /* Razmak između dugmeta i srca */
	position: relative;
	font-size: 20px; /* Prilagodite veličinu srca ako je potrebno */
}

.btn {
	height: 38px; /* Visina dugmeta */
}

.btn:hover {
	background-color: #138496; /* Tamnija nijansa na hover */
}

<!--
SLIKE MODAL : --> /* Stilovi za modalni prozor */ .modal {
	display: none; /* Modal je skriven dok se ne aktivira */
	position: fixed;
	z-index: 1;
	padding-top: 60px;
	left: 0;
	top: 0;
	width: 100%;
	height: 100%;
	overflow: auto;
	background-color: rgba(0, 0, 0, 0.8);
}

.modal-content {
	margin: auto;
	display: block;
	width: 80%;
	max-width: 700px;
}

#caption {
	text-align: center;
	color: #ccc;
	font-size: 20px;
	padding: 10px 0;
}

.close {
	position: absolute;
	top: 15px;
	right: 35px;
	color: #f1f1f1;
	font-size: 40px;
	font-weight: bold;
	cursor: pointer;
}

.close:hover, .close:focus {
	color: #bbb;
	text-decoration: none;
	cursor: pointer;
}

.image-container {
    text-align: center; /* Centriranje sadržaja unutar kontejnera */
}

.image-thumbnail {
    display: inline-block; /* Obezbeđuje da se slika ponaša kao inline element za centriranje */
    max-width: 100%; /* Sprečava preveliku širinu slike */
    height: auto; /* Automatski prilagođava visinu slike */
}

</style>

<link rel="stylesheet" type="text/css" href="../css/review.css">

<!-- Uključi jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Uključi Bootstrap JS -->
<script
	src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

<!-- Uključi Bootstrap CSS -->
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">



</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand">Turistički Aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<c:if test="${user.role == 'ROLE_ADMIN'}">
					<!--  li class="nav-item"><a class="nav-link"
						href="/risTourist/categories/new">Dodaj novu kategoriju</a></li>  -->
					<li class="nav-item"><a class="nav-link"
						href="/risTourist/tours/newTourPackage">Dodaj novi aranžman</a></li>
				</c:if>

				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages">Poruke</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/tours/favourites">Omiljene destinacije</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list">Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist">Odjavi
						se</a></li>
			</ul>
		</div>
	</nav>

	<div class="container mt-5">
		<div class="row">
			<!-- Leva kolona - profil korisnika -->
			<div class="col-md-4">
				<div class="card mt-4">
					<div class="card-body">
						<h4 class="card-title">Dobrodošli, ${user.username}!</h4>
						<p class="card-text">
							<strong>Email: </strong> ${user.email} <br> <strong>Ime:
							</strong> ${user.firstName} <br> <strong>Prezime: </strong>
							${user.lastName} <br> <strong>Datum registracije: </strong>
							${user.createdAt} <br>
						</p>
						<a href="/risTourist/users/profile?edit=true"
							class="btn btn-primary">Izmeni profil</a>

					</div>
				</div>

				<!-- Prikazivanje forme za izmenu podataka ako je 'showEditForm' true -->
				<c:if test="${showEditForm}">
					<h3 class="mt-4">Izmeni podatke</h3>
					<form action="/risTourist/users/updateProfile" method="post">
						<div class="form-group">
							<label for="firstName">Ime</label> <input type="text"
								class="form-control" id="firstName" name="firstName"
								value="${user.firstName}" required>
						</div>
						<div class="form-group">
							<label for="lastName">Prezime</label> <input type="text"
								class="form-control" id="lastName" name="lastName"
								value="${user.lastName}" required>
						</div>
						<div class="form-group">
							<label for="email">Email</label> <input type="email"
								class="form-control" id="email" name="email"
								value="${user.email}" required>
						</div>
						<div class="form-group">
							<label for="password">Lozinka</label> <input type="password"
								class="form-control" id="password" name="password"
								placeholder="Unesite novu lozinku (ako želite da promenite)">
						</div>
						<div class="form-group">
							<label for="password2">Ponovite lozinku</label> <input
								type="password" class="form-control" id="password2"
								name="password2"
								placeholder="Ponovite novu lozinku (ako želite da promenite)">
						</div>
						<div class="form-group">
							<input type="text" id="username" name="username"
								value="${user.username}" hidden>
						</div>
						<button type="submit" class="btn btn-primary">Sačuvaj
							izmene</button>
						<a href="/risTourist/users/profile?edit=false"
							class="btn btn-secondary">Odustani</a>
					</form>

				</c:if>
				<c:if test="${not empty editedMessage and flag == true}">
					<div class="alert alert-success">${editedMessage}</div>
				</c:if>

				<!-- Prikazivanje poruke o grešci -->
				<c:if test="${not empty editedMessage and flag == false}">
					<div class="alert alert-danger">${editedMessage}</div>
				</c:if>
				<div class="card mt-4">
					<div class="card-body">
						<p>
							<a
								href="/risTourist/reports/reportForReviews/${userId}?idCategory=${categoryId}"
								class="card-text">Preuzmi izvestaj sa recenzijama </a>
						</p>
						<p>
							<a
								href="/risTourist/reports/favoriteDestinations/${userId}?idCategory=${categoryId}"
								class="card-text">Preuzmi spisak omiljenih destinacija</a>
						</p>
						<p>
							<a
								href="/risTourist/reports/tourPackagesDetails/${userId}?idCategory=${categoryId}"
								class="card-text">Preuzmi spisak svih destinacija </a>
						</p>
						<p>
							<a
								href="/risTourist/api/email/reportForReviews/${userId}?idCategory=${categoryId}"
								class="card-text"> Posalji izveštaj sa recenzijama na email</a>
						</p>
						<p>
							<a
								href="/risTourist/api/email/favoriteDestinations/${userId}?idCategory=${categoryId}"
								class="card-text"> Posalji spisak omiljenih destinacija na
								email</a>
						</p>
						<p>
							<a
								href="/risTourist/api/email/tourPackagesDetails/${userId}?idCategory=${categoryId}"
								class="card-text"> Posalji spisak svih destinacija na email</a>
						</p>
					</div>
				</div>
			</div>


			<!-- Desna kolona - lista aranžmana i filter kategorije -->
			<div class="col-md-8">
				<h3 class="mb-4">Dostupni turistički aranžmani</h3>

				<!-- Filter po kategorijama -->
				<form method="get" action="/risTourist/users/userPage">
					<div class="form-group">
						<label for="categorySelect">Izaberite kategoriju</label> <select
							class="form-control" id="categorySelect" name="categoryId">
							<option value="-1">Sve kategorije</option>
							<c:forEach var="cat" items="${categories}">
								<option value="${cat.id}"
									${cat.id == categoryId ? 'selected' : -1}>${cat.name}</option>
							</c:forEach>
						</select>
					</div>
					<button type="submit" class="btn btn-primary mt-2">Filtriraj</button>

				</form>

				<c:if test="${not empty successMessageResponse}">
					<div class="alert alert-success mt-3">${successMessageResponse}</div>
				</c:if>
				<!-- Poruka o grešci -->
				<c:if test="${not empty errorMessageResponse}">
					<div class="alert alert-danger mt-3">${errorMessageResponse}</div>
				</c:if>
				
				
				<!-- Prikaz aranžmana -->
				<c:if test="${not empty tourPackages}">
					<div class="row mt-4">
						<c:forEach var="packageTour" items="${tourPackages}">
							<div class="col-md-6 mb-4">
								<div class="card tour-package-card">
									<!-- Dodali smo specifičnu klasu -->
									<div class="card-body">
										<!-- Naslov -->
										<h5 class="card-title">${packageTour.title}</h5>

										<!-- Slika -->
										<div class="image-container">
											<c:if test="${not empty packageTour.tourpackageimages}">
												<img src="${packageTour.tourpackageimages[0].imageUrl}"
													alt="${packageTour.tourpackageimages[0].imageUrl}"
													class="image-thumbnail"
													style="max-width: 100%; height: auto; cursor: pointer;"
													data-toggle="modal" data-target="#imageModal" />
											</c:if>
										</div></br>

										<div id="imageModal" class="modal fade" tabindex="-1"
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
														<img id="modalImage" src="" alt="Slika"
															style="width: 100%; height: auto;" />
													</div>
													<!-- 
										            <div class="modal-footer">
										                <button id="prevImage" class="btn btn-secondary">Prethodna</button>
										                <button id="nextImage" class="btn btn-primary">Sledeća</button>
										            </div>
										            
										             -->
												</div>
											</div>
										</div>

										<!-- Opis sa skrolom -->
										<p class="card-text">${packageTour.description}</p>

										<!-- Cena -->
										<p>
											<strong>Cena: </strong>${packageTour.price} EUR
										</p>

										<!-- Dugmad i ocene -->
										<div class="d-flex align-items-center mb-3">
											<!-- Dugme "Detalji" -->
											<a href="javascript:void(0)" class="btn btn-info mr-2"
												onclick="loadTourPackageDetails(${packageTour.id})">Detalji</a>

											<!-- Forma za dodavanje u omiljene -->
											<form action="/risTourist/users/addDestinationToFavorites"
												method="POST">
												<input type="hidden" name="destinationId"
													value="${packageTour.id}">
												<button type="submit" class="favorite-button">
													<i class="fa fa-heart"
														style="font-size: 20px; ${userFavoriteDestinations.contains(packageTour.id) ? 'color: red;' : 'color: pink;'}"></i>
												</button>
											</form>
										</div>

										<!-- Ocene i recenzije -->
										<form
											action="/risTourist/users/userPage?ptId=${packageTour.id}"
											method="post">
											<input type="hidden" name="tourPackageId"
												value="${packageTour.id}"> <label for="rating">Ocena:</label><br>
											<div class="star-rating">
												<input type="radio" id="star5_${packageTour.id}"
													name="rating" value="5" /> <label
													for="star5_${packageTour.id}">&#9733;</label> <input
													type="radio" id="star4_${packageTour.id}" name="rating"
													value="4" /> <label for="star4_${packageTour.id}">&#9733;</label>
												<input type="radio" id="star3_${packageTour.id}"
													name="rating" value="3" /> <label
													for="star3_${packageTour.id}">&#9733;</label> <input
													type="radio" id="star2_${packageTour.id}" name="rating"
													value="2" /> <label for="star2_${packageTour.id}">&#9733;</label>
												<input type="radio" id="star1_${packageTour.id}"
													name="rating" value="1" /> <label
													for="star1_${packageTour.id}">&#9733;</label>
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
				<c:if test="${empty tourPackages}">
					<p class="text-muted">Trenutno nema dostupnih aranžmana.</p>
				</c:if>
			</div>
		</div>
	</div>


	<!-- Modal sa statičkim podacima -->
	<div class="modal fade" id="tourPackageModal" tabindex="-1"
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
				<div class="modal-body" id="tourPackageDetails" style="max-height: 400px; overflow-y: auto;"></div>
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
    fetch('/risTourist/users/tourPackageDetails?packageTourId=' + packageTourId)
        .then(response => {
            if (!response.ok) {
                console.error('Network response was not ok');
                throw new Error('Network response was not ok');
            }
            return response.json();
        })
        .then(data => {
            console.log('Data:', data);

            if (data) {
                // Dobijanje modalnog tela
                const detailsElement = document.getElementById('tourPackageDetails');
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
                $('#tourPackageModal').modal('show');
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
	    $('#imageModal').on('show.bs.modal', function(event) {
	        var image = $(event.relatedTarget).attr('src'); // Uzimamo izvor slike koja je kliknuta
	        var currentIndex = images.indexOf(image);
	        
	        // Postavite prvu sliku u modal
	        $('#modalImage').attr('src', image);

	        // Promenite sliku na prethodnu
	        $('#prevImage').click(function() {
	            if (currentIndex > 0) {
	                currentIndex--;
	                $('#modalImage').attr('src', images[currentIndex]);
	            }
	        });

	        // Promenite sliku na sledeću
	        $('#nextImage').click(function() {
	            if (currentIndex < images.length - 1) {
	                currentIndex++;
	                $('#modalImage').attr('src', images[currentIndex]);
	            }
	        });
	    });
	});




	</script>

</body>
</html>
