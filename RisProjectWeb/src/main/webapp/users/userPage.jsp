<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Početna - Turistički Aranžmani</title>


<style>
</style>
<link rel="stylesheet" type="text/css" href="../css/review.css">

<!-- Uključi jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Uključi Bootstrap JS -->
<script
	src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

<!-- Font Awesome za ikonice -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<!-- Uključi Bootstrap CSS -->
<link
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/userPage.css">


</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand" href="/risTourist/tours/availableDestinations"><i
			class="fas fa-map-marked-alt mr-2"></i> Turistički Aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<c:if test="${user.role == 'ROLE_ADMIN'}">
					<!--  li class="nav-item"><a class="nav-link"
						href="/risTourist/categories/new">Dodaj novu kategoriju</a></li>  -->
					<li class="nav-item"><a class="nav-link"
						href="/risTourist/tours/newTourPackage"> <i
							class="fa-solid fa-plus"> </i> Dodaj novi aranžman
					</a></li>
				</c:if>

				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages" style="color: orange;"> <i
						class="fas fa-inbox mr-1"></i> Poruke
				</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/tours/favourites" style="color: green;"> <i
						class="fas fa-heart mr-1"></i>Omiljene destinacije
				</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list" style="color: blue;"><i
						class="fas fa-user-friends mr-1"></i>Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist"
					style="color: red;"><i class="fas fa-sign-out-alt mr-1"></i>
						Odjavi se</a></li>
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
							<fmt:formatDate value="${user.createdAt}"
								pattern="dd.MM.yyyy HH:mm" />
							<br>
						</p>
						<a href="/risTourist/users/profile?edit=true"
							class="btn btn-outline-primary">Izmeni profil</a>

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
						<button type="submit" class="btn btn-outline-primary">Sačuvaj
							izmene</button>
						<a href="/risTourist/users/profile?edit=false"
							class="btn btn-outline-danger">Odustani</a>
					</form>

				</c:if>
				<c:if test="${not empty message and flag == true}">
					<div class="alert alert-success">${message}</div>
				</c:if>

				<!-- Prikazivanje poruke o grešci -->
				<c:if test="${not empty errorMessage and flag == false}">
					<div class="alert alert-danger">${errorMessage}</div>
				</c:if>
				<div class="card mt-4">
					<div class="card-body">
						<i class="fa-solid fa-download"></i></br> <a
							href="/risTourist/reports/reportForReviews/${userId}?idCategory=${categoryId}"
							class="card-text" style="color: green;">Izvestaj sa
							recenzijama </a></br> <a
							href="/risTourist/reports/favoriteDestinations/${userId}?idCategory=${categoryId}"
							class="card-text" style="color: green;">Spisak omiljenih
							destinacija</a></br> <a
							href="/risTourist/reports/tourPackagesDetails/${userId}?idCategory=${categoryId}"
							class="card-text" style="color: green;">Spisak svih
							destinacija </a></br> </br> <i class="fa-solid fa-envelope"> </i></br> <a
							href="/risTourist/api/email/reportForReviews/${userId}?idCategory=${categoryId}"
							class="card-text" style="color: purple;"> Posalji izveštaj sa
							recenzijama</a></br> <a
							href="/risTourist/api/email/favoriteDestinations/${userId}?idCategory=${categoryId}"
							class="card-text" style="color: purple;"> Posalji spisak
							omiljenih destinacija</a></br> <a
							href="/risTourist/api/email/tourPackagesDetails/${userId}?idCategory=${categoryId}"
							class="card-text" style="color: purple;"> Posalji spisak svih
							destinacija</a></br>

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


					<div class="d-flex justify-content-between mt-2">
						<button type="submit" name="action" value="active"
							class="btn btn-outline-primary mt-2">Prikaži destinacije</button>
						<c:if test="${user.role == 'ROLE_ADMIN'}">
							<button type="submit" name="action" value="deleted"
								class="btn btn-outline-danger mt-2">Prikazi obrisane
								destinacije</button>
						</c:if>
					</div>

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
											<c:if test="${not empty imagesByTourPackage[packageTour.id]}">
												<img src="${imagesByTourPackage[packageTour.id][0]}"
													alt="Slika destinacije" class="image-thumbnail" />
											</c:if>

											<c:if test="${empty imagesByTourPackage[packageTour.id]}">
												<img src="/images/default.jpg" alt="Nema slike"
													class="image-thumbnail" />
											</c:if>
										</div>
										</br>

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

										<!-- Opis sa skrolom -->
										<p class="card-text">${packageTour.description}</p>

										<!-- Cena -->
										<p>
											<strong>Cena od </strong>${packageTour.price} EUR
										</p>

										<!-- Dugmad i ocene -->
										<div class="d-flex align-items-center mb-3">
											<!-- Ikonica za detalj -->
											<a href="javascript:void(0)"
												onclick="loadTourPackageDetails(${packageTour.id})"> <i
												class="fa-solid fa-circle-info"></i></a>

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
											<c:if test="${user.role == 'ROLE_ADMIN'}">
												<form action="/risTourist/tours/deleteDestination"
													method="POST" class="ml-auto">
													<input type="hidden" name="destinationId"
														value="${packageTour.id}">

													<button type="submit" class="trash-button">
														<c:choose>
															<c:when test="${packageTour.isDeleted == 1}">
																<i class="fa-solid fa-trash-arrow-up"
																	style="color: green;"></i>
																<!-- obrisane destinacije -->
															</c:when>
															<c:otherwise>
																<i class="fa-solid fa-trash" style="color: red;"></i>
																<!-- aktivne destinacije -->
															</c:otherwise>
														</c:choose>
													</button>
												</form>
											</c:if>

											<c:if test="${user.role == 'ROLE_ADMIN'}">
												<button type="button" class="btn btn-link p-0 ml-2"
													data-toggle="modal"
													data-target="#editModal${destination.id}"
													data-id="${packageTour.id}"
													data-title="${packageTour.title}"
													data-description="${packageTour.description}"
													data-price="${packageTour.price}"
													data-category="${packageTour.category.id}"
													data-image="${not empty imagesByTourPackage[packageTour.id] ? imagesByTourPackage[packageTour.id][0] : '/images/default.jpg'}">

													<i class="fa-solid fa-pen-to-square"></i>

												</button>

												<!-- 
												</form> -->
											</c:if>

										</div>
										<!-- Ocene i recenzije -->
										<c:if test="${action != 'deleted'}">
											<form
												action="/risTourist/users/userPage?ptId=${packageTour.id}"
												method="post">
												<input type="hidden" name="tourPackageId"
													value="${packageTour.id}"> <label for="rating">ocena:</label>
												<c:set var="rating" value="${avgRatings[packageTour.id]}" />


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
												<br>
												<c:if
													test="${not empty errorMessageReview and errorPackageId == packageTour.id}">
													<div class="alert alert-danger mt-2">${errorMessageReview}</div>
												</c:if>
												<button type="submit" class="btn btn-outline-primary mt-2">
													Pošaljite recenziju i ocenu</button>

											</form>
										</c:if>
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
					<h5 class="modal-title" id="exampleModalLabel">
						<i class="fa-solid fa-circle-info"></i>
					</h5>
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body" id="tourPackageDetails"
					style="max-height: 400px; overflow-y: auto;"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-dismiss="modal">Zatvori</button>
				</div>
			</div>
		</div>
	</div>


	<!-- Modal za edit destinacije -->
	<div class="modal fade" id="editModal" tabindex="-1" role="dialog"
		aria-labelledby="editModalLabel" aria-hidden="true">
		<div class="modal-dialog modal-lg modal-dialog-centered"
			role="document">
			<div class="modal-content border-primary shadow-sm">
				<form action="/risTourist/tours/updateDestination" method="POST"
					enctype="multipart/form-data">
					<div class="modal-header bg-primary text-white">
						<h5 class="modal-title" id="editModalLabel">
							<i class="fa-solid fa-pen-to-square"></i> Izmeni destinaciju
						</h5>
						<button type="button" class="close text-white"
							data-dismiss="modal" aria-label="Close">
							<span aria-hidden="true">&times;</span>
						</button>
					</div>

					<div class="modal-body p-4">
						<input type="hidden" id="editId" name="id" />

						<div class="form-group">
							<label for="editTitle">Naziv destinacije</label> <input
								type="text" class="form-control form-control-lg" id="editTitle"
								name="title" placeholder="Unesite naziv destinacije" required />
						</div>

						<div class="form-group">
							<label for="editDescription">Opis</label>
							<textarea class="form-control" id="editDescription"
								name="description" rows="4"
								placeholder="Unesite opis destinacije"></textarea>
						</div>

						<div class="form-row">
							<div class="form-group col-md-6">
								<label for="editPrice">Cena (EUR)</label> <input type="number"
									class="form-control" id="editPrice" name="price" min="1"
									placeholder="Unesite cenu" required />
							</div>

							<div class="form-group col-md-6">
								<label for="editCategory">Kategorija</label> <select
									class="form-control" id="editCategory" name="categoryId">
									<c:forEach var="cat" items="${categories}">
										<option value="${cat.id}">${cat.name}</option>
									</c:forEach>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label>Trenutna slika:</label><br> <img id="currentImage"
								src="" alt="Trenutna slika"
								style="max-width: 200px; border-radius: 8px;">

						</div>

						<div class="form-group">
							<label for="imageFile">Promeni sliku:</label><br> <input
								type="file" id="imageFile" name="imageFile" accept="image/*">
						</div>


					</div>

					<div class="modal-footer">
						<button type="submit" class="btn btn-success">
							<i class="fa-solid fa-check"></i> Sačuvaj izmene
						</button>
						<button type="button" class="btn btn-secondary"
							data-dismiss="modal">
							<i class="fa-solid fa-times"></i> Otkaži
						</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<c:if test="${not empty validationErrors}">
		<div class="alert alert-danger">
			<ul>
				<c:forEach var="err" items="${validationErrors}">
					<li>${err.defaultMessage}</li>
				</c:forEach>
			</ul>
		</div>
	</c:if>

	<script>
	

	function loadTourPackageDetails(packageTourId) {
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

                const detailsElement = document.getElementById('tourPackageDetails');
                if (detailsElement) {

                    detailsElement.innerHTML = '';

                    const titleElement = document.createElement('h4');
                    titleElement.textContent = data.title;
                    detailsElement.appendChild(titleElement);

                    const descriptionElement = document.createElement('p');
                    descriptionElement.innerHTML = '<strong>Opis: </strong> ' + data.description;
                    detailsElement.appendChild(descriptionElement);

                    const priceElement = document.createElement('p');
                    priceElement.innerHTML = '<strong>Cena od </strong> ' + data.price.toFixed(2) + '  <i class="fa-solid fa-euro-sign"></i>' ; 
                    
                    detailsElement.appendChild(priceElement);
                }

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

	$('#editModal').on('show.bs.modal', function (event) {
		  const button = $(event.relatedTarget);
		  $('#editId').val(button.data('id'));
		  $('#editTitle').val(button.data('title'));
		  $('#editDescription').val(button.data('description'));
		  $('#editPrice').val(button.data('price'));
		  $('#editCategory').val(button.data('category'));
		  
		  const imageUrl = button.data('image');
		    $('#currentImage').attr('src', imageUrl);
		});

	
	</script>
	<footer class="bg-light text-center text-muted py-3 mt-auto">
		&copy; 2025 Turistički Aranžmani </footer>
</body>
</html>
