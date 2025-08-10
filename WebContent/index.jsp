<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.beans.*, java.util.*, javax.servlet.ServletOutputStream, java.io.*"%>
<!DOCTYPE html>
<html>
<head>
	<title>Vibe Wear</title>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">

	<!-- Bootstrap & FontAwesome -->
	<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
	<link rel="stylesheet" href="css/changes.css">

	<!-- jQuery + Bootstrap JS -->
	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
	<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

	<style>
		.productname {
			font-weight: bold;
			font-size: 16px;
			margin-top: 10px;
			color: #333;
		}
		.productinfo {
			font-size: 13px;
			color: #555;
			margin: 5px 0;
		}
		.price {
			font-size: 15px;
			color: #000;
			font-weight: bold;
		}
		.product-card {
			margin-bottom: 30px;
		}
		.thumbnail img {
			height: 180px;
			width: 100%;
			object-fit: contain;
		}
	</style>
</head>

<body style="background-color: #ffffff;">

<%
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");


ProductServiceImpl prodDao = new ProductServiceImpl();
List<ProductBean> products = new ArrayList<ProductBean>();

String search = request.getParameter("search");
String type = request.getParameter("type");
String message = "All Products";
if (search != null) {
	products = prodDao.searchAllProducts(search);
	message = "Showing Results for '" + search + "'";
} else if (type != null) {
	products = prodDao.getAllProductsByType(type);
	message = "Showing Results for '" + type + "'";
} else {
	products = prodDao.getAllProducts();
}
if (products.isEmpty()) {
	message = "No items found for the search '" + (search != null ? search : type) + "'";
	products = prodDao.getAllProducts();
}
%>

<!-- Header -->
<jsp:include page="header.jsp" />

<!-- Bootstrap Carousel Slider with Auto-Slide -->
<div id="bannerCarousel" class="carousel slide" data-ride="carousel" style="width: 96%; margin: 30px auto; border-radius: 2rem; overflow: hidden;">
	<ol class="carousel-indicators">
		<li data-target="#bannerCarousel" data-slide-to="0" class="active"></li>
		<li data-target="#bannerCarousel" data-slide-to="1"></li>
		<li data-target="#bannerCarousel" data-slide-to="2"></li>
		<li data-target="#bannerCarousel" data-slide-to="3"></li>
	</ol>
	<div class="carousel-inner" role="listbox">
		<div class="item active">
			<img src="./images/slide1.png" alt="Slide 1" style="width:100%; height: 80vh; object-fit: cover;">
		</div>
		<div class="item">
			<img src="./images/souledstore.png" alt="Slide 2" style="width:100%; height: 80vh; object-fit: cover;">
		</div>
		<div class="item">
			<img src="./images/ss2.png" alt="Slide 3" style="width:100%; height: 80vh; object-fit: cover;">
		</div>
		<div class="item">
			<img src="./images/122.png" alt="Slide 3" style="width:100%; height: 80vh; object-fit: cover;">
		</div>
	</div>
	<a class="left carousel-control" href="#bannerCarousel" role="button" data-slide="prev">
		<span class="glyphicon glyphicon-chevron-left" aria-hidden="true"></span>
		<span class="sr-only">Previous</span>
	</a>
	<a class="right carousel-control" href="#bannerCarousel" role="button" data-slide="next">
		<span class="glyphicon glyphicon-chevron-right" aria-hidden="true"></span>
		<span class="sr-only">Next</span>
	</a>
</div>

<script>
	$(document).ready(function () {
		$('#bannerCarousel').carousel({
			interval: 3000,
			pause: false
		});
	});
</script>

<div class="container">
	<div class="row">
		<div class="col-xs-12">
			<div class="text-center" style="color: black; font-size: 14px; font-weight: bold; margin: 15px 0;">
				<%=message%>
			</div>
		</div>
	</div>

	<div class="row">
	<%
	for (ProductBean product : products) {
		int cartQty = new CartServiceImpl().getCartItemCount(userName, product.getProdId());
	%>
		<div class="col-sm-6 col-md-4 col-lg-3 product-card">
			<div class="thumbnail text-center">
				<img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product Image" />
				<div class="product-details">
					<p class="productname"><%=product.getProdName()%></p>
					<%
						String description = product.getProdInfo();
						description = description.substring(0, Math.min(description.length(), 100));
					%>
					<p class="productinfo"><%=description%>...</p>
					<p class="price">Rs <%=product.getProdPrice()%></p>
					<form method="post" style="display: flex; flex-direction: column; gap: 10px;">
					<%
					if (cartQty == 0) {
					%>
						<button type="submit" formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1" class="btn btn-success">
							<i class="fa fa-cart-plus"></i> Add to Cart
						</button>
						<button type="submit" formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1" class="btn btn-primary">
							<i class="fa fa-bolt"></i> Buy Now
						</button>
					<%
					} else {
					%>
						<button type="submit" formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=0" class="btn btn-danger">
							<i class="fa fa-trash"></i> Remove from Cart
						</button>
						<button type="submit" formaction="cartDetails.jsp" class="btn btn-primary">
							<i class="fa fa-credit-card"></i> Checkout
						</button>
					<%
					}
					%>
					</form>
				</div>
			</div>
		</div>
	<%
	}
	%>
	</div>
</div>

<%@ include file="footer.html" %>

</body>
</html>