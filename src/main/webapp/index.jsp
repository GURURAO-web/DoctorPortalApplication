<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ taglib prefix="f" uri="http://www.springframework.org/tags/form"%>
<html>
<head>
<!-- CSS only -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
<!-- JavaScript Bundle with Popper -->
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
	crossorigin="anonymous"></script>
<title>Spring MVC</title>
</head>
<body style="background-color: #b1e6bc">
	<div class="container mt-5">
		<h1 align="center" style="font-weight: bold;">Doctor Portal</h1>
		<a href="add-doctor" class="btn btn-info" style="font-weight: bold;">Add
			New Doctor</a>

		<table class="table mt-5 table-info">
			<thead>
				<tr>
					<th scope="col">ID</th>
					<th scope="col">Name</th>
					<th scope="col">Age</th>
					<th scope="col">Gender</th>
					<th scope="col">Specialization</th>
					<th scope="col">Qualification</th>
					<th scope="col">Experience</th>
					<th scope="col">Consultation Fee</th>
					<th scope="col">Hospital Name</th>
					<th scope="col">Department</th>
					<th scope="col">Availability</th>
					<th scope="col">Shift</th>
					<th scope="col">License Number</th>
					<th scope="col">Date of Joining</th>
					<th scope="col">Is Available</th>
					<th scope="col">Action</th>
				</tr>
			</thead>

			<tbody>
				<c:forEach var="doc" items="${list}">
					<tr>
						<th scope="row"><c:out value="${doc.doctor_id}" /></th>
						<td><c:out value="${doc.doctor_name}" /></td>
						<td><c:out value="${doc.doctor_age}" /></td>
						<td><c:out value="${doc.doctor_gender}" /></td>
						<td><c:out value="${doc.doctor_specialization}" /></td>
						<td><c:out value="${doc.doctor_qualification}" /></td>
						<td><c:out value="${doc.doctor_experience}" /></td>
						<td><c:out value="${doc.doctor_consultation_fee}" /></td>
						<td><c:out value="${doc.doctor_hospital_name}" /></td>
						<td><c:out value="${doc.doctor_department}" /></td>
						<td><c:out value="${doc.doctor_availability}" /></td>
						<td><c:out value="${doc.doctor_shift}" /></td>
						<td><c:out value="${doc.doctor_license_number}" /></td>
						<td><c:out value="${doc.doctor_data_of_joining}" /></td>
						<td><c:out value="${doc.doctor_is_available}" /></td>

						<td><a
							href="editdoctorform/<c:out value="${doc.doctor_id}"/>"
							class="btn btn-warning">Edit</a> <a
							href="deletedoctor/<c:out value="${doc.doctor_id}"/>"
							class="btn btn-danger">Delete</a></td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
</body>
</html>
