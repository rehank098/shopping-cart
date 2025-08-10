<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
	<title>Login | Vibe Wear</title>
	<meta name="viewport" content="width=device-width, initial-scale=1">

	<!-- Bootstrap CDN -->
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
	<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

	<!-- Custom CSS -->
	<link rel="stylesheet" href="css/changes.css">

	<!-- Inline Enhancements -->
	<style>
		.login-card {
			background: #ffffff;
			border-radius: 10px;
			box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
			padding: 30px;
			margin-top: 60px;
		}
		.login-title {
			color: #2d2d30;
			font-weight: bold;
			margin-bottom: 20px;
		}
		label {
			font-weight: 500;
		}
		.btn-login {
			width: 100%;
			padding: 10px;
			font-weight: bolder;
			letter-spacing: 1px;
			background-color: #2d2d30;
			color: white;
			border: none;
			border-radius: 4px;
			
		}
		.btn-login:hover {
			background-color: #1a1a1a;
		
		}
		.login-message {
			color: #007bff;
			font-weight: 500;
			margin-top: 10px;
		}
	</style>
</head>
<body style="background-color: #f9f9f9;">

<%
    request.setAttribute("hideSearch", true);
%>
<%@ include file="header.jsp" %>




	<%
		String message = request.getParameter("message");
	%>

	<!-- Login Form Section -->
	<div class="container">
		<div class="row">
			<div class="col-md-4 col-md-offset-4 col-sm-8 col-sm-offset-2 login-card">
				<h2 class="text-center login-title">Login to Vibe Wear</h2>

				<% if (message != null) { %>
					<p class="text-center login-message"><%= message %></p>
				<% } %>

				<form action="./LoginSrv" method="post">
					<div class="form-group">
						<label for="username">Username (Email)</label>
						<input type="email" class="form-control" name="username" id="username" placeholder="Enter your email" required>
					</div>

					<div class="form-group">
						<label for="password">Password</label>
						<input type="password" class="form-control" name="password" id="password" placeholder="Enter password" required>
					</div>

					<div class="form-group">
						<label for="userrole">Login As</label>
						<select class="form-control" name="usertype" id="userrole" required>
							<option value="customer" selected>CUSTOMER</option>
							<option value="admin">ADMIN</option>
						</select>
					</div>

					<button type="submit" class="btn btn-login">Login</button>
				</form>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<%@ include file="footer.html"%>

</body>
</html>
