<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Novi turistički aranžman</title>

<!-- Bootstrap -->
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<!-- Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js"></script>
<style>
</style>

<link rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/css/newTourPackage.css">


</head>
<body>

	<!-- Navigacija -->
	<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm">
		<a class="navbar-brand font-weight"
			href="/risTourist/tours/availableDestinations"> <i
			class="fas fa-map-marked-alt mr-2"></i> Turistički Aranžmani
		</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/tours/favourites" style="color: green;"><i
						class="fas fa-heart mr-1"></i>Omiljene destinacije</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list" style="color: blue;"><i
						class="fas fa-user-friends mr-1"></i>Prijateljstva</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/userPage?userId=${userId}"
					style="color: purple;"><i class="fas fa-user mr-1"></i>Moj
						profil</a></li>
				<li class="nav-item"><a class="nav-link text-danger"
					href="/risTourist" style="color: red;"><i
						class="fas fa-sign-out-alt mr-1"></i>Odjavi se</a></li>
			</ul>
		</div>
	</nav>

	<!-- Glavni sadržaj -->
	<div class="container flex-grow-1 d-flex justify-content-center">
		<div class="row w-100">
			<!-- Forma za dodavanje aranžmana -->
			<div class="col-lg-6 col-md-12 mb-4">
				<div class="card h-100">
					<div class="card-header bg-primary text-white text-center">
						<i class="fas fa-plus mr-2"></i>Dodaj novi aranžman
					</div>
					<div class="card-body">
						<c:if test="${not empty successMessageTP}">
							<div class="alert alert-success alert-dismissible fade show"
								role="alert">
								<i class="fas fa-check-circle mr-2"></i> ${successMessageTP}
								<button type="button" class="close" data-dismiss="alert"
									aria-label="Close">
									<span aria-hidden="true">&times;</span>
								</button>
							</div>
						</c:if>
						<c:if test="${not empty errorMessageTP}">
							<div class="alert alert-danger alert-dismissible fade show"
								role="alert">
								<i class="fas fa-exclamation-triangle mr-2"></i>
								${errorMessageTP}
								<button type="button" class="close" data-dismiss="alert"
									aria-label="Close">
									<span aria-hidden="true">&times;</span>
								</button>
							</div>
						</c:if>

						<form action="/risTourist/tours/createNew" method="post"
							enctype="multipart/form-data">
							<div class="form-group">
								<label for="title">Naslov:</label> <input type="text"
									class="form-control" id="title" name="title" maxlength="100"
									required>
							</div>
							<div class="form-group">
								<label for="description">Opis:</label>
								<textarea class="form-control" id="description"
									name="description" required></textarea>
							</div>
							<div class="form-group">
								<label for="price">Cena:</label> <input type="number"
									class="form-control" id="price" name="price" step="0.01"
									required>
							</div>
							<div class="form-group">
								<label for="categoryId">Kategorija:</label> <select
									class="form-control  form-control-lg" id="categoryId"
									name="categoryId" required>
									<c:forEach var="cat" items="${categories}">
										<option value="${cat.id}">${cat.name}</option>
									</c:forEach>
								</select>
							</div>
							<div class="form-group">
								<label for="image"><i class="fas fa-upload mr-2"></i>Izaberite
									sliku:</label> <input type="file" name="image" id="image"
									class="form-control-file" accept="image/*" required>
							</div>
							<input type="hidden" name="userId" value="${userId}">
							<button type="submit" class="btn btn-primary w-100">
								<i class="fas fa-plus mr-1"></i> Dodaj Aranžman
							</button>
						</form>
					</div>
				</div>
			</div>

			<!-- Forma za dodavanje kategorije -->
			<div class="col-lg-6 col-md-12 mb-4">
				<div class="card">
					<!--  h-100 -->
					<div class="card-header bg-secondary text-white text-center">
						<i class="fas fa-tags mr-2"></i>Dodaj novu kategoriju
					</div>
					<div class="card-body">
						<c:if test="${not empty successMessageCat}">
							<div class="alert alert-success alert-dismissible fade show"
								role="alert">
								<i class="fas fa-check-circle mr-2"></i> ${successMessageCat}
								<button type="button" class="close" data-dismiss="alert"
									aria-label="Close">
									<span aria-hidden="true">&times;</span>
								</button>
							</div>
						</c:if>
						<c:if test="${not empty errorMessageCat}">
							<div class="alert alert-danger alert-dismissible fade show"
								role="alert">
								<i class="fas fa-exclamation-triangle mr-2"></i>
								${errorMessageCat}
								<button type="button" class="close" data-dismiss="alert"
									aria-label="Close">
									<span aria-hidden="true">&times;</span>
								</button>
							</div>
						</c:if>

						<form action="/risTourist/categories/add" method="post"
							enctype="multipart/form-data">
							<div class="form-group">
								<label for="name">Naziv kategorije:</label> <input type="text"
									class="form-control" id="name" name="name" maxlength="100"
									required>
							</div>
							<div class="form-group">
								<label for="categoryDescription">Opis kategorije:</label>
								<textarea class="form-control" id="categoryDescription"
									name="description" required></textarea>
							</div>
							<div class="form-group">
								<label for="imageCat"><i class="fas fa-upload mr-2"></i>Izaberite
									sliku:</label> <input type="file" name="imageCat" id="imageCat"
									class="form-control-file" accept="image/*" required>
							</div>
							<button type="submit" class="btn btn-secondary w-100">
								<i class="fas fa-tags mr-1"></i> Dodaj kategoriju
							</button>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<footer class="bg-light text-center text-muted py-3 mt-auto">
		&copy; 2025 Turistički Aranžmani </footer>