<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Početna - Turistički Aranžmani</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
	<!-- Navigacija -->
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand" >Turistički Aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
			<!-- 
				<c:if test="${user.role == 'ROLE_ADMIN'}">
					<li class="nav-item"><a class="nav-link"
						href="/risTourist/categories/new">Dodaj novu kategoriju</a></li>
				</c:if>
				 -->
				<c:if test="${user.role == 'ROLE_ADMIN'}">
					<li class="nav-item"><a class="nav-link"
						href="/risTourist/tours/newTourPackage">Dodaj novi aranžman</a></li>
				</c:if>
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
		<div class="row">
			<div class="col-md-6">
				<div class="card shadow-sm">
					<div class="card-header bg-primary text-white">Dodaj novi aranžman</div>
					<div class="card-body">


						<form action="/risTourist/tours/createNew" method="post" enctype="multipart/form-data">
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
									class="form-control" id="categoryId" name="categoryId" required>
									<c:forEach var="cat" items="${categories}">
										<option value="${cat.id}">${cat.name}</option>
									</c:forEach>
								</select>
							</div>
							<div class="form-group">
						    	<label for="image">Izaberite sliku:</label>
						        <input type="file" name="image" id="image" class="form-control" accept="image/*" required>
						    </div>
							<input type="hidden" name="userId" value="${userId}">
							<button type="submit" class="btn btn-primary btn-block mt-3">Dodaj
								Aranžman</button>
						</form>
						<!-- Prikaz poruka -->
						<c:if test="${not empty successMessageTP}">
							<div class="alert alert-success">${successMessageTP}</div>
						</c:if>
						<c:if test="${not empty errorMessageTP}">
							<div class="alert alert-danger">${errorMessageTP}</div>
						</c:if>
					</div>
				</div>
			</div>

			<div class="col-md-6">
				<div class="card shadow-sm">
					<div class="card-header bg-secondary text-white">Dodaj novu kategoriju</div>
					<div class="card-body">
						<form action="/risTourist/categories/add" method="post" enctype="multipart/form-data">
							<div class="form-group">
								<label for="name">Naziv kategorije:</label> <input type="text"
									class="form-control" id="name" name="name" maxlength="100"
									required>
							</div>
							<div class="form-group">
								<label for="description">Opis kategorije:</label>
								<textarea class="form-control" id="categoryDescription"
									name="description" required></textarea>
							</div>
							<div class="form-group">
						    	<label for="imageCat">Izaberite sliku:</label>
						        <input type="file" name="imageCat" id="imageCat" class="form-control" accept="image/*" required>
						    </div>
							<button type="submit" class="btn btn-secondary btn-block mt-3">Dodaj
								Kategoriju</button>
						</form>
						<!-- Prikaz poruka -->
						<c:if test="${not empty successMessageCat}">
							<div class="alert alert-success">${successMessageCat}</div>
						</c:if>
						<c:if test="${not empty errorMessageCat}">
							<div class="alert alert-danger">${errorMessageCat}</div>
						</c:if>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
