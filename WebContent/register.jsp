<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%
	request.setAttribute("hideSearch", true); // Hide search bar like login.jsp
%>
<!DOCTYPE html>
<html>
<head>
	<title>Register</title>
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
	<link rel="stylesheet" href="css/changes.css">
	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
	<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

	<style>
		body {
			background-color: #E6F9E6;
			font-family: 'Segoe UI', sans-serif;
		}
		.card {
			background-color: #fff;
			padding: 30px;
			border-radius: 10px;
			box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
			margin-top: 40px;
		}
		.card h2 {
			color: green;
			margin-bottom: 20px;
		}
		.card label {
			font-weight: 500;
		}
	</style>
</head>
<body>

	<!-- Include header -->
	<%@ include file="header.jsp" %>

	<%
		String message = request.getParameter("message");
	%>

	<!-- Centered Registration Card -->
	<div class="container">
		<div class="row">
			<div class="col-md-6 col-md-offset-3 card">
				<h2 class="text-center" style="color:#000000">Registration Form</h2>

				<% if (message != null) { %>
					<p class="text-center" style="color: blue;"><%= message %></p>
				<% } %>

				<form action="./RegisterSrv" method="post">
					<div class="row">
						<div class="col-md-6 form-group">
							<label for="username">Name</label>
							<input type="text" name="username" class="form-control" id="username" required>
						</div>
						<div class="col-md-6 form-group">
							<label for="email">Email</label>
							<input type="email" name="email" class="form-control" id="email" required>
						</div>
					</div>

					<div class="form-group">
						<label for="address">Address</label>
						<textarea name="address" class="form-control" id="address" required></textarea>
					</div>

					<div class="row">
						<div class="col-md-6 form-group">
							<label for="mobile">Mobile</label>
							<input type="number" name="mobile" class="form-control" id="mobile" required>
						</div>
						<div class="col-md-6 form-group">
							<label for="pincode">Pin Code</label>
							<input type="number" name="pincode" class="form-control" id="pincode" required>
						</div>
					</div>

					<div class="row">
						<div class="col-md-6 form-group">
							<label for="password">Password</label>
							<input type="password" name="password" class="form-control" id="password" required>
						</div>
						<div class="col-md-6 form-group">
							<label for="confirmPassword">Confirm Password</label>
							<input type="password" name="confirmPassword" class="form-control" id="confirmPassword" required>
						</div>
					</div>

					<div class="row text-center">
						<div class="col-md-6" style="margin-bottom: 10px;">
							<button type="reset" class="btn btn-danger btn-block">Reset</button>
						</div>
						<div class="col-md-6">
							<button type="submit" class="btn btn-success btn-block" style="color: white; background-color:black;"  >Register</button>
						</div>
					</div>
				</form>
			</div>
		</div>
	</div>

	<!-- Include footer -->
	<%@ include file="footer.html" %>
</body>
</html>
