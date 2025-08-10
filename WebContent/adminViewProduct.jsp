<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*, com.shashi.beans.*, java.util.*, javax.servlet.ServletOutputStream, java.io.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Products</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap + FontAwesome -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    
    <!-- Custom Styles -->
    <link rel="stylesheet" href="css/changes.css">

    <!-- jQuery + Bootstrap JS -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body style="background-color: #ffffff;">

<%
    // Session/User Validation
    String userName = (String) session.getAttribute("username");
    String password = (String) session.getAttribute("password");
    String userType = (String) session.getAttribute("usertype");

    if (userType == null || !userType.equals("admin")) {
        response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
    } else if (userName == null || password == null) {
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    }

    // Product Logic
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
        message = "No Products";
        products = prodDao.getAllProducts();
    }

    // Group products by category
    Map<String, List<ProductBean>> categorizedProducts = new LinkedHashMap<>();
    List<String> categories = Arrays.asList("Shirts", "TShirt", "Jeans", "TrackPants", "Hoodies", "Sneakers", "Jackets");

    for (String cat : categories) {
        List<ProductBean> group = new ArrayList<>();
        for (ProductBean p : products) {
            if (p.getProdType().equalsIgnoreCase(cat)) {
                group.add(p);
            }
        }
        if (!group.isEmpty()) {
            categorizedProducts.put(cat, group);
        }
    }
%>

<jsp:include page="header.jsp" />

<!-- Bootstrap Carousel Slider with Auto-Slide -->
<div id="bannerCarousel" class="carousel slide" data-ride="carousel" style="width: 96%; margin: 30px auto; border-radius: 2rem; overflow: hidden;">
	<ol class="carousel-indicators">
		<li data-target="#bannerCarousel" data-slide-to="0" class="active"></li>
		<li data-target="#bannerCarousel" data-slide-to="1"></li>
		<li data-target="#bannerCarousel" data-slide-to="2"></li>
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

<div class="text-center" style="color: black; font-size: 32px; font-weight: bold; margin-top: 20px;">
    <%=message%>
</div>

<%
    for (Map.Entry<String, List<ProductBean>> entry : categorizedProducts.entrySet()) {
        String catName = entry.getKey();
        List<ProductBean> catProducts = entry.getValue();
%>

<div class="text-center" style="color: black; font-size: 28px; font-weight: bold; margin: 40px 0 20px;">
    <%= catName.equalsIgnoreCase("TShirt") ? "T-Shirts" : catName + "" %>
</div>

<div class="container products">
    <div class="row">

        <%
        for (ProductBean product : catProducts) {
        %>
        <div class="col-sm-6 col-md-4 col-lg-3 product-card">
            <div class="thumbnail">
                <img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product Image">
                <div class="product-details">
                    <p class="productname"><%=product.getProdName()%></p>
                    <p class="productinfo"><%=product.getProdInfo()%></p>
                    <p class="price">Rs <%=product.getProdPrice()%></p>
                    <form method="post" style="display: flex; justify-content: space-between; gap: 4%;">
                        <button type="submit"
                                formaction="./RemoveProductSrv?prodid=<%=product.getProdId()%>"
                                class="btn btn-danger">
                            <i class="fa fa-trash"></i> Remove
                        </button>
                        <button type="submit"
                                formaction="updateProduct.jsp?prodid=<%=product.getProdId()%>"
                                class="btn btn-primary">
                            <i class="fa fa-edit"></i> Update
                        </button>
                    </form>
                </div>
            </div>
        </div>
        <%
        }
        %>

    </div>
</div>

<%
    }
%>

<%@ include file="footer.html" %>

</body>
</html>
