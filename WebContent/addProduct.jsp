<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Product</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap & FontAwesome -->
<link rel="stylesheet" 
      href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
<link rel="stylesheet" href="css/changes.css">
<style>
.form-container {
    border: 2px solid #000;      /* black border */
    border-radius: 10px;
    background: #fff !important; /* solid white background */
    padding: 20px;
    box-shadow: 0px 0px 10px rgba(0,0,0,0.08); /* soft black shadow */
    margin-top: 30px;
    color: #000;                 /* main text color black */
}

/* Heading */
.form-container h2 {
    font-weight: bold;
    color: #000;    /* black heading text */
    margin-bottom: 15px;
}

/* Labels */
.form-container label {
    font-weight: bold;
    color: #222;    /* slightly muted black for labels */
}

/* Buttons */
.form-container .btn-success {
    background-color: #28a745 !important;
    border-color: #28a745 !important;
    font-weight: bold;
    color: #fff !important; /* white button text for contrast */
}
.form-container .btn-success:hover {
    background-color: #218838 !important;
    color: #fff !important;
}
.form-container .btn-danger {
    background-color: #dc3545 !important;
    border-color: #dc3545 !important;
    font-weight: bold;
    color: #fff !important;
}
.form-container .btn-danger:hover {
    background-color: #bd2130 !important;
    color: #fff !important;
}
</style>
</head>

<body>
<%
/* Checking the user credentials */
String userType = (String) session.getAttribute("usertype");
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");

if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
} else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
}
%>

<!-- Common header -->
<jsp:include page="header.jsp" />

<%
String message = request.getParameter("message");
%>

<div class="container">
    <div class="row">
        <form action="./AddProductSrv" method="post" enctype="multipart/form-data" 
              class="col-md-6 col-md-offset-3 form-container">
            
            <h2 class="text-center">Product Addition Form</h2>
            <% if (message != null) { %>
                <p style="color: blue; text-align: center; font-weight: bold;">
                    <%=message%>
                </p>
            <% } %>

            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Product Name</label>
                    <input type="text" placeholder="Enter Product Name" name="name" 
                           class="form-control" required>
                </div>
                <div class="col-md-6 form-group">
                    <label>Product Type</label>
                    <select name="type" class="form-control" required>
                        <option value="Tshirts">Tshirts</option>
                        <option value="Shirts">Shirts</option>
                        <option value="Jeans">Jeans</option>
                        <option value="Trackpants">Trackpants</option>
                        <option value="Hoodies">Hoodies</option>
                        <option value="Sneakers">Sneakers</option>
                        
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label>Product Description</label>
                <textarea name="info" class="form-control" required></textarea>
            </div>

            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Unit Price</label>
                    <input type="number" placeholder="Enter Unit Price" name="price" 
                           class="form-control" required>
                </div>
                <div class="col-md-6 form-group">
                    <label>Stock Quantity</label>
                    <input type="number" placeholder="Enter Stock Quantity" name="quantity"
                           class="form-control" required>
                </div>
            </div>

            <div class="form-group">
                <label>Product Image</label>
                <input type="file" name="image" class="form-control" required>
            </div>

            <div class="row">
                <div class="col-md-6 text-center" style="margin-bottom: 5px;">
                    <button type="reset" class="btn btn-danger">Reset</button>
                </div>
                <div class="col-md-6 text-center">
                    <button type="submit" class="btn btn-success">Add Product</button>
                </div>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.html"%>

</body>
</html>
