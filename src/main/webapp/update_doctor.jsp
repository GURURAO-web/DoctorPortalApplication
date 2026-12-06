<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%>
<%@ taglib prefix="f" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Doctor</title>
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
</head>
<body style="background-color: #e2e2e2">
	<div class="container mt-5">
		<div class="card " style="width: 25rem;">
			<div class="card-body">
				<h5 class="card-title " align="center">Edit Doctor</h5>
				<f:form modelAttribute="doctor" action="update" method="post">


					<f:hidden path="doctor_id" />

					<div class="form-group mb-3">
						<label>Doctor Name</label>
						<f:input path="doctor_name" class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Age</label>
						<f:input path="doctor_age" type="number" class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Gender</label>
						<f:select path="doctor_gender" class="form-control">
							<f:option value="" label="-- Select Gender --" />
							<f:option value="Male" label="Male" />
							<f:option value="Female" label="Female" />
							<f:option value="Other" label="Other" />
						</f:select>
					</div>

					<div class="form-group mb-3">
						<label>Specialization</label>
						<f:input path="doctor_specialization" class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Qualification</label>
						<f:input path="doctor_qualification" class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Experience (Years)</label>
						<f:input path="doctor_experience" type="number"
							class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Consultation Fee</label>
						<f:input path="doctor_consultation_fee" type="number" step="0.01"
							class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Hospital Name</label>
						<f:input path="doctor_hospital_name" class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Department</label>
						<f:input path="doctor_department" class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Availability</label>
						<f:input path="doctor_availability" class="form-control"
							placeholder="e.g. Monday - Friday" />
					</div>

					<div class="form-group mb-3">
						<label>Shift</label>
						<f:select path="doctor_shift" class="form-control">
							<f:option value="" label="-- Select Shift --" />
							<f:option value="Morning" label="Morning" />
							<f:option value="Afternoon" label="Afternoon" />
							<f:option value="Evening" label="Evening" />
							<f:option value="Night" label="Night" />
						</f:select>
					</div>

					<div class="form-group mb-3">
						<label>License Number</label>
						<f:input path="doctor_license_number" class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Date of Joining</label>
						<f:input path="doctor_data_of_joining" type="date"
							class="form-control" />
					</div>

					<div class="form-group mb-3">
						<label>Doctor Availability Status</label>
						<f:select path="doctor_is_available" class="form-control">
							<f:option value="true" label="Available" />
							<f:option value="false" label="Not Available" />
						</f:select>
					</div>

					<div class="form-group mt-4 text-center">
						<input type="submit" value="Update Doctor" class="btn btn-warning">
						<a href="viewDoctors" class="btn btn-secondary">Cancel</a>
					</div>


				</f:form>
			</div>
		</div>
	</div>
</body>
</html>
