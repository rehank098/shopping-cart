<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.shashi.service.impl.*, com.shashi.service.*"%>

<!DOCTYPE html>
<html>
<head>
    <title>Logout Header</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap + FontAwesome -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="css/changes.css">

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

    <!-- Custom Navbar Styling -->
<style>
/* Force navbar background */
.navbar-default {
    background-color: #000 !important;
    border-color: #000 !important;
}

/* Brand text white for all states */
.navbar-default .navbar-brand,
.navbar-default .navbar-brand:focus,
.navbar-default .navbar-brand:active,
.navbar-default .navbar-brand:visited {
    color: #fff !important;
}

/* On hover */
.navbar-default .navbar-brand:hover {
    color: #ffcc00 !important;
}

/* Nav links white */
.navbar-default .navbar-nav > li > a {
    color: #fff !important;
}
.navbar-default .navbar-nav > li > a:hover {
    color: #ffcc00 !important;
}

/* Dropdown styling */
.navbar-nav .dropdown-menu {
    background-color: #000 !important;
}
.navbar-nav .dropdown-menu > li > a {
    color: #fff !important;
}
.navbar-nav .dropdown-menu > li > a:hover {
    background-color: #333 !important;
    color: #ffcc00 !important;
}
</style>
</head>

<body style="background-color: #FFFFFF;">

<!-- Company Header -->
<div style="margin-top: 45px; background-color: #000000; color: white; padding: 20px 20px; position: relative;">
    <div class="container-fluid" style="position: relative; min-height: 100px;">
        
        <!-- Center Logo -->
        <div style="position: absolute; left: 50%; top: 50%; transform: translate(-50%, -50%); text-align: center;">
            <img src="./images/logo-removebg-preview.png" alt="Vibe Wear Logo" style="height: 80px; margin-bottom: 5px;">
            <h6 style="color: white; font-family: cursive; margin: 0;">Where Style Meets Your Vibe</h6>
        </div>

        <!-- Search Bar -->
        <div style="position: absolute; bottom: 0; right: 0;">
            <%
                Boolean hideSearch = (Boolean) request.getAttribute("hideSearch");
                if (hideSearch == null || !hideSearch) {
            %>
            <form class="form-inline" action="index.jsp" method="get" style="margin-bottom: 0;">
                <div class="input-group" style="margin-top: 10px;">
                    <input type="text" class="form-control" size="30" name="search" placeholder="Search Items" required>
                    <div class="input-group-btn">
                        <input type="submit" class="btn btn-danger" value="Search" style="margin-left:5px;" />
                    </div>
                </div>
            </form>
            <%
                }
            %>
        </div>
    </div>
</div>

<%
String userType = (String) session.getAttribute("usertype");

if (userType == null) {
%>
<!-- Guest Navbar -->
<nav class="navbar navbar-default navbar-fixed-top">
    <div class="container-fluid">
        <div class="navbar-header" >
            <button type="button" class="navbar-toggle" data-toggle="collapse"
                    data-target="#myNavbar">
                <span class="icon-bar"></span><span class="icon-bar"></span><span class="icon-bar"></span>
            </button>
            <a class="navbar-brand" href="<%=request.getContextPath()%>/index.jsp">
                <span class="glyphicon glyphicon-home">&nbsp;</span>VIBE WEAR
            </a>
        </div>
        <div class="collapse navbar-collapse" id="myNavbar" >
            <ul class="nav navbar-nav navbar-right" >
                <li><a href="login.jsp">Login</a></li>
                <li><a href="register.jsp">Register</a></li>
                <li><a href="index.jsp">Products</a></li>
                <li class="dropdown"><a class="dropdown-toggle" data-toggle="dropdown" href="#">Category <span class="caret"></span></a>
                    <ul class="dropdown-menu">
                        <li><a href="index.jsp?type=shirts">Shirts</a></li>
                        <li><a href="index.jsp?type=tshirts">Tshirts</a></li>
                        <li><a href="index.jsp?type=jeans">Jeans</a></li>
                        <li><a href="index.jsp?type=trackpant">Trackpant</a></li>
                        <li><a href="index.jsp?type=hoodie">Hoodie</a></li>
                        <li><a href="index.jsp?type=sneakers">Sneakers</a></li>
                       
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<%
} else if ("customer".equalsIgnoreCase(userType)) {
    int notf = new CartServiceImpl().getCartCount((String) session.getAttribute("username"));
%>
<!-- Customer Navbar -->
<nav class="navbar navbar-default navbar-fixed-top">
    <div class="container-fluid">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle" data-toggle="collapse"
                    data-target="#myNavbar">
                <span class="icon-bar"></span><span class="icon-bar"></span><span class="icon-bar"></span>
            </button>
            <a class="navbar-brand" href="userHome.jsp"><span class="glyphicon glyphicon-home">&nbsp;</span>VIBE WEAR</a>
        </div>
        <div class="collapse navbar-collapse" id="myNavbar">
            <ul class="nav navbar-nav navbar-right">
                <li><a href="userHome.jsp">Products</a></li>
                <li class="dropdown"><a class="dropdown-toggle" data-toggle="dropdown" href="#">Category <span class="caret"></span></a>
                    <ul class="dropdown-menu">
                        <li><a href="userHome.jsp?type=shirts">Shirts</a></li>
                        <li><a href="userHome.jsp?type=tshirts">Tshirts</a></li>
                        <li><a href="userHome.jsp?type=jeans">Jeans</a></li>
                        <li><a href="userHome.jsp?type=trackpant">Trackpant</a></li>
                        <li><a href="userHome.jsp?type=hoodie">Hoodie</a></li>
                        <li><a href="userHome.jsp?type=sneakers">Sneakers</a></li>
                      
                    </ul>
                </li>
                <li>
                    <a href="cartDetails.jsp" style="display: flex; align-items: center;">
                        <i class="fa fa-shopping-cart"></i>
                        <% if (notf > 0) { %>
                            <span class="badge" style="margin-left: 5px;"><%=notf%></span>
                        <% } %>
                    </a>
                </li>
                <li><a href="orderDetails.jsp">Orders</a></li>
                <li><a href="userProfile.jsp">Profile</a></li>
                <li><a href="./LogoutSrv">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<%
} else {
%>
<!-- Admin Navbar -->
<nav class="navbar navbar-default navbar-fixed-top">
    <div class="container-fluid">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle" data-toggle="collapse"
                    data-target="#myNavbar">
                <span class="icon-bar"></span><span class="icon-bar"></span><span class="icon-bar"></span>
            </button>
            <a class="navbar-brand" href="adminViewProduct.jsp"><span class="glyphicon glyphicon-home">&nbsp;</span>VIBE WEAR</a>
        </div>
        <div class="collapse navbar-collapse" id="myNavbar">
            <ul class="nav navbar-nav navbar-right">
                <li><a href="adminViewProduct.jsp">Products</a></li>
                <li class="dropdown"><a class="dropdown-toggle" data-toggle="dropdown" href="#">Category <span class="caret"></span></a>
                    <ul class="dropdown-menu">
                        <li><a href="adminViewProduct.jsp?type=shirts">Shirts</a></li>
                        <li><a href="adminViewProduct.jsp?type=tshirts">Tshirts</a></li>
                        <li><a href="adminViewProduct.jsp?type=jeans">Jeans</a></li>
                        <li><a href="adminViewProduct.jsp?type=trackpant">Trackpant</a></li>
                        <li><a href="adminViewProduct.jsp?type=hoodie">Hoodie</a></li>
                        <li><a href="adminViewProduct.jsp?type=sneakers">Sneakers</a></li>
                        
                    </ul>
                </li>
                <li><a href="adminStock.jsp">Stock</a></li>
                <li><a href="shippedItems.jsp">Shipped</a></li>
                <li><a href="unshippedItems.jsp">Orders</a></li>
                <li class="dropdown"><a class="dropdown-toggle" data-toggle="dropdown" href="#">Update Items <span class="caret"></span></a>
                    <ul class="dropdown-menu">
                        <li><a href="addProduct.jsp">Add Product</a></li>
                        <li><a href="removeProduct.jsp">Remove Product</a></li>
                        <li><a href="updateProductById.jsp">Update Product</a></li>
                    </ul>
                </li>
                <li><a href="./LogoutSrv">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>
<%
}
%>

</body>
</html>
