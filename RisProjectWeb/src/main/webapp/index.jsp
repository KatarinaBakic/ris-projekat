<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Turistički aranžmani</title>

<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" type="text/css" href="css/homepage.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>
<body>
	<!-- Header sa linkovima za registraciju i prijavu -->
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class="navbar-brand"><i class="fas fa-map-marked-alt mr-2"></i>Turistički aranžmani</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/login" style ="color:blue;">Prijavite se</a></li>
				<li class="nav-item"><a class="nav-link"
					href="/risTourist/users/registration" style ="color:green;">Registrujte se</a></li>
			</ul>
		</div>
	</nav>

	<div class="container mt-5">
		<h2 class="text-center">Dostupni turistički aranžmani</h2>

		<div class="category-container">
			<c:forEach items="${categories}" var="category">
				<div class="category-card">

					<h2>${category.name}</h2>
					<img src="${category.imageUrl}" alt="${category.imageUrl}"
						class="category-image" />
					<div class="card-content">
						<!-- Ograničen opis sa opcijom "Prikaži više" -->
		                <p>
		                    <span class="short-description">
		                        <c:choose>
		                            <c:when test="${fn:length(category.description) > 150}">
		                                ${category.description.substring(0, 150)}...
		                            </c:when>
		                            <c:otherwise>
		                                ${category.description}
		                            </c:otherwise>
		                        </c:choose>
		                    </span>
		                    <span class="full-description" style="display: none;">
		                        ${category.description}
		                    </span>
		                    <c:if test="${fn:length(category.description) > 150}">
		                    <a href="#" class="toggle-description" onclick="toggleDescription(event, this)">Prikaži više</a>
		                    </c:if>
		                </p>

						<!-- Provera da li kategorija ima aranžmane -->
						<c:if test="${category.tourPackages != null and not empty category.tourPackages}">
							<ul>
								<c:forEach var="packagee" items="${category.tourPackages}">
									<li><strong>${packagee.title}</strong> - Cena od: <fmt:formatNumber
											value="${packagee.price}" /> EUR<br></li>
								</c:forEach>
							</ul>
						</c:if>

						<c:if
							test="${category.tourPackages == null or empty category.tourPackages}">
							<p>Trenutno nema aranžmana u ovoj kategoriji.</p>
						</c:if>
					</div>

				</div>
			</c:forEach>
		</div>
	</div>


	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
		
		
		<!-- JavaScript za prikaz/opciju "Prikaži više" -->
    <script>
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
    </script>
</body>
</html>
