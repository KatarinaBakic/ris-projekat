<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Turisticka organizacija</title>
</head>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tour Packages</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
	<div class="container mt-5">
		<h1>Tour Packages</h1>
		<table class="table table-bordered">
			<thead class="thead-light">
				<tr>
					<th>Title</th>
					<th>Description</th>
					<th>Price</th>
					<th>Category</th>
					<th>Created At</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="tourPackage" items="${tourPackages}">
					<tr>
						<td>${tourPackage.title}</td>
						<td>${tourPackage.description}</td>
						<td>${tourPackage.price}</td>
						<td>${tourPackage.category.name}</td>
						<td>${tourPackage.createdAt}</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
</body>
</html>
