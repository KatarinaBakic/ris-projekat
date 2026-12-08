<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Turistički aranžmani</title>

<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" type="text/css"
	href="<c:url value='/css/homepage.css' />">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand"><i class="fas fa-map-marked-alt mr-2"></i>Turistički
			aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<c:if test="${user.role == 'ROLE_ADMIN'}">
					<li class="nav-item"><a class="nav-link"
						href="/risTourist/tours/newTourPackage"> <i
							class="fa-solid fa-plus"></i> Dodaj novi aranžman
					</a></li>
				</c:if>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/message/messages" style="color: orange;"> <i
						class="fas fa-inbox mr-1"></i> Poruke
				</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/tours/favourites" style="color: green;"> <i
						class="fas fa-heart mr-1"></i> Omiljene destinacije
				</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/friend/list" style="color: blue;"> <i
						class="fas fa-user-friends mr-1"></i> Prijateljstva
				</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/userPage?userId=${userId}"
					style="color: purple;"><i class="fas fa-user mr-1"></i>Moj
						profil</a></li>
				<li class="nav-item"><a class="nav-link" href="/risTourist"
					style="color: red;"> <i class="fas fa-sign-out-alt mr-1"></i>
						Odjavi se
				</a></li>
			</ul>
		</div>
	</nav>

	<div class="container mt-5">
		<h2 class="text-center mb-5">Dostupni turistički aranžmani</h2>

		<div class="category-container">
			<c:forEach items="${categories}" var="category">
				<div class="category-card">
					<h2>${category.name}</h2>
					<img src="${category.imageUrl}" alt="${category.imageUrl}"
						class="category-image" />
					<div class="card-content">
						<p>
							<span class="short-description"> <c:choose>
									<c:when test="${fn:length(category.description) > 150}">
                                    ${category.description.substring(0, 150)}...
                                </c:when>
									<c:otherwise>
                                    ${category.description}
                                </c:otherwise>
								</c:choose>
							</span> <span class="full-description" style="display: none;">
								${category.description} </span>
							<c:if test="${fn:length(category.description) > 150}">
								<a href="#" class="toggle-description"
									onclick="toggleDescription(event, this)">Prikaži više</a>
							</c:if>
						</p>

						<c:if
							test="${category.tourPackages != null and not empty category.tourPackages}">
							<ul>
								<c:forEach var="packagee" items="${category.tourPackages}">
									<li><strong>${packagee.title}</strong> - Cena od: <fmt:formatNumber
											value="${packagee.price}" /> EUR</li>
								</c:forEach>
							</ul>
						</c:if>
						<c:if
							test="${category.tourPackages == null or empty category.tourPackages}">
							<p>Trenutno nema aranžmana u ovoj kategoriji.</p>
						</c:if>
					</div>

					<!-- Admin dugmići sa ikonama -->
					<c:if test="${user.role == 'ROLE_ADMIN'}">
						<div class="admin-actions mt-2">
							<button type="button"
								class="btn btn-sm btn-outline-primary edit-category-btn"
								data-id="${category.id}" data-name="${category.name}"
								data-description="${category.description}"
								data-imageurl="${category.imageUrl}" title="Uredi kategoriju">
								<i class="fa-solid fa-pen-to-square"></i>
							</button>

							<form action="/risTourist/categories/delete" method="post"
								style="display: inline;">
								<input type="hidden" name="id" value="${category.id}">
								<button type="button" class="btn btn-sm btn-outline-danger"
									onclick="confirmDeleteCategory(this.form)"
									title="Obriši kategoriju">
									<i class="fa-solid fa-trash"></i>
								</button>
							</form>
						</div>
					</c:if>
				</div>
			</c:forEach>
		</div>
	</div>

	<!-- Modal: jedan za sve kategorije -->
	<div class="modal fade" id="editCategoryModal" tabindex="-1"
		role="dialog">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<form action="/risTourist/categories/edit" method="post"
					enctype="multipart/form-data">
					<div class="modal-header">
						<h5 class="modal-title">Izmeni kategoriju</h5>
						<button type="button" class="close" data-dismiss="modal">
							<span>&times;</span>
						</button>
					</div>
					<div class="modal-body">
						<input type="hidden" name="categoryId" id="modalCategoryId">
						<div class="form-group">
							<label>Naziv</label> <input type="text" class="form-control"
								name="name" id="modalCategoryName">
						</div>
						<div class="form-group">
							<label>Opis</label>
							<textarea class="form-control" name="description"
								id="modalCategoryDescription"></textarea>
						</div>
						<div class="form-group">
							<label for="imageCat"><i class="fas fa-upload mr-2"></i>Izaberite
								sliku:</label> <input type="file" name="imageUrl"
								id="modalCategoryImageUrl" class="form-control-file"
								accept="image/*"> <img id="previewImage" src=""
								style="max-width: 100%; margin-top: 10px; display: none;">
						</div>
					</div>
					<div class="modal-footer">
						<button type="submit" class="btn btn-success">Sačuvaj</button>
						<button type="button" class="btn btn-secondary"
							data-dismiss="modal">Otkaži</button>
						<small class="form-text text-muted">Ako ne izaberete novu
							sliku, zadržaće se postojeća.</small>
					</div>
				</form>
			</div>
		</div>
	</div>

	<!-- Modal za potvrdu brisanja -->
	<div class="modal fade" id="confirmDeleteModal" tabindex="-1"
		role="dialog">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title">Potvrda brisanja</h5>
					<button type="button" class="close" data-dismiss="modal">&times;</button>
				</div>
				<div class="modal-body">Da li ste sigurni da želite da
					obrišete ovu kategoriju?</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-dismiss="modal">Ne</button>
					<button type="button" class="btn btn-danger" id="confirmDeleteBtn">Da</button>
				</div>
			</div>
		</div>
	</div>

	<!-- JS -->
	<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
	<script
		src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

	<script>
		// Toggle opis
		function toggleDescription(event, link) {
			event.preventDefault();
			const card = link.closest('.category-card');
			const shortDesc = card.querySelector('.short-description');
			const fullDesc = card.querySelector('.full-description');

			if (shortDesc.style.display === 'none') {
				shortDesc.style.display = 'inline';
				fullDesc.style.display = 'none';
				link.textContent = 'Prikaži više';
			} else {
				shortDesc.style.display = 'none';
				fullDesc.style.display = 'inline';
				link.textContent = 'Prikaži manje';
			}
		}

		// Modal za edit kategorije
		$(document).ready(function() {
			$('.edit-category-btn').click(function() {
				const button = $(this);
				$('#modalCategoryId').val(button.data('id'));
				$('#modalCategoryName').val(button.data('name'));
				$('#modalCategoryDescription').val(button.data('description'));
				$('#previewImage').attr('src', button.data('imageurl')).show();
				$('#editCategoryModal').modal('show');
			});
		});

		// Modal za potvrdu brisanja
		let formToDelete = null;
		function confirmDeleteCategory(form) {
			formToDelete = form;
			$('#confirmDeleteModal').modal('show');
		}
		$('#confirmDeleteBtn').on('click', function() {
			if (formToDelete) {
				formToDelete.submit();
				formToDelete = null;
				$('#confirmDeleteModal').modal('hide');
			}
		});

		// Preview slike
		$('#modalCategoryImageUrl').change(function(e) {
			const file = e.target.files[0];
			if (file) {
				const reader = new FileReader();
				reader.onload = function(event) {
					$('#previewImage').attr('src', event.target.result).show();
				};
				reader.readAsDataURL(file);
			}
		});
	</script>

</body>
</html>
