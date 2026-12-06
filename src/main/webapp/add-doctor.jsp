<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%-- <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> --%>
<%@ taglib prefix="f" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Doctor</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

<style>
body {
	background-color: #e2e2e2;
}

.doctor-card {
	max-width: 750px;
	margin: auto;
	border-radius: 12px;
}

.card-title {
	font-weight: bold;
	color: #198754;
}

label {
	font-weight: 600;
	margin-bottom: 5px;
}

.form-group {
	margin-bottom: 15px;
}
</style>

</head>

<body>

	<div class="container mt-5 mb-5">

		<div class="card doctor-card shadow">

			<div class="card-body p-4">

				<h3 class="card-title text-center mb-4">Add New Doctor</h3>

				<f:form modelAttribute="doctor" action="add" method="post">

					<div class="row">

						<!-- Doctor Name -->
						<div class="col-md-6 form-group">
							<label>Doctor Name</label>
							<f:input path="doctor_name" class="form-control"
								placeholder="Enter doctor name" required="required" />
						</div>

						<!-- Doctor Age -->
						<div class="col-md-6 form-group">
							<label>Age</label>
							<f:input path="doctor_age" type="number" class="form-control"
								placeholder="Enter age" />
						</div>

						<!-- Gender -->
						<div class="col-md-6 form-group">
							<label>Gender</label>
							<f:select path="doctor_gender" class="form-select">
								<f:option value="" label="Select Gender" />
								<f:option value="Male" label="Male" />
								<f:option value="Female" label="Female" />
								<f:option value="Other" label="Other" />
							</f:select>
						</div>

						<!-- Specialization -->
						<div class="col-md-6 form-group">
							<label>Specialization</label>
							<f:input path="doctor_specialization" class="form-control"
								placeholder="Enter specialization" />
						</div>

						<!-- Qualification -->
						<div class="col-md-6 form-group">
							<label>Qualification</label>
							<f:input path="doctor_qualification" class="form-control"
								placeholder="Enter qualification" />
						</div>

						<!-- Experience -->
						<div class="col-md-6 form-group">
							<label>Experience (Years)</label>
							<f:input path="doctor_experience" type="number"
								class="form-control" placeholder="Enter experience" />
						</div>

						<!-- Consultation Fee -->
						<div class="col-md-6 form-group">
							<label>Consultation Fee (₹)</label>
							<f:input path="doctor_consultation_fee" type="number" step="0.01"
								class="form-control" placeholder="Enter consultation fee" />
						</div>

						<!-- Hospital Name -->
						<div class="col-md-6 form-group">
							<label>Hospital Name</label>
							<f:input path="doctor_hospital_name" class="form-control"
								placeholder="Enter hospital name" />
						</div>

						<!-- Department -->
						<div class="col-md-6 form-group">
							<label>Department</label>
							<f:input path="doctor_department" class="form-control"
								placeholder="Enter department" />
						</div>

						<!-- Availability -->
						<div class="col-md-6 form-group">
							<label>Availability Details</label>
							<f:input path="doctor_availability" class="form-control"
								placeholder="e.g. Monday - Saturday" />
						</div>

						<!-- Shift -->
						<div class="col-md-6 form-group">
							<label>Shift</label>
							<f:select path="doctor_shift" class="form-select">
								<f:option value="" label="Select Shift" />
								<f:option value="Morning" label="Morning" />
								<f:option value="Afternoon" label="Afternoon" />
								<f:option value="Evening" label="Evening" />
								<f:option value="Night" label="Night" />
							</f:select>
						</div>

						<!-- License Number -->
						<div class="col-md-6 form-group">
							<label>License Number</label>
							<f:input path="doctor_license_number" class="form-control"
								placeholder="Enter license number" />
						</div>

						<!-- Date of Joining -->
						<div class="col-md-6 form-group">
							<label>Date of Joining</label>
							<f:input path="doctor_data_of_joining" type="date"
								class="form-control" />
						</div>

						<!-- Doctor Available -->
						<div class="col-md-12 form-group">
							<label>Doctor Status</label>
							<f:select path="doctor_is_available" class="form-select">
								<f:option value="true" label="Available" />
								<f:option value="false" label="Not Available" />
							</f:select>
						</div>

					</div>

					<div class="text-center mt-4">

						<input type="submit" value="Add Doctor"
							class="btn btn-success px-4 fw-bold" /> <a href="viewdoctors"
							class="btn btn-secondary px-4"> Cancel </a>

					</div>

				</f:form>

			</div>
		</div>
	</div>

</body>
</html>
