
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.dao.ProductDao" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Products</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
background:linear-gradient(135deg,#141e30,#243b55);
font-family:Arial,sans-serif;
color:white;
min-height:100vh;
}

.product-card{
background:#2d3e50;
padding:20px;
border-radius:20px;
transition:0.4s;
box-shadow:0 0 20px rgba(0,0,0,0.4);
height:100%;
}

.product-card:hover{
transform:translateY(-10px);
box-shadow:0 0 30px rgba(0,255,150,0.5);
}

.product-card img{
width:100%;
height:250px;
object-fit:cover;
border-radius:15px;
}

.navbar{
box-shadow:0 0 20px rgba(0,0,0,0.5);
}

footer{
margin-top:50px;
}

</style>

</head>

<body>

<nav class="navbar navbar-dark bg-dark p-3">

<div class="container-fluid">

<h3 class="text-white">
E-Commerce
</h3>

<a href="admin_login.jsp"
class="btn btn-secondary">
Admin
</a>

<a href="cart.jsp"
class="btn btn-warning me-2">
Cart
</a>

<a href="myOrders.jsp"
class="btn btn-info me-2">
My Orders
</a>

<a href="logout"
class="btn btn-danger">
Logout
</a>

</div>

</div>

</nav>

<div class="container mt-5">

<%
String msg = request.getParameter("msg");

if("added".equals(msg)){
%>

<div class="alert alert-success text-center">
 Product Added To Cart Successfully!
</div>

<%
}
%>

<h1 class="text-center mb-4">
Our Products
</h1>

<!-- Search Box -->

<div class="row mb-4">

<div class="col-md-6 mx-auto">

<form method="get" action="products.jsp">

<div class="input-group">

<input type="text"
name="search"
class="form-control"
placeholder="Search Product...">

<button class="btn btn-primary">
Search
</button>

</div>

</form>

</div>

</div>

<!-- Category Buttons -->

<div class="text-center mb-4">

<a href="products.jsp"
class="btn btn-light">
All
</a>

<a href="products.jsp?category=Electronics"
class="btn btn-primary">
Electronics
</a>

<a href="products.jsp?category=Fashion"
class="btn btn-success">
Fashion
</a>

<a href="products.jsp?category=Sports"
class="btn btn-warning">
Sports
</a>

<a href="products.jsp?category=Home"
class="btn btn-info">
Home
</a>

</div>

<div class="row">

<%

try{

ProductDao dao =
new ProductDao();

String search =
request.getParameter("search");

String category =
request.getParameter("category");

ResultSet rs;

if(search != null &&
!search.trim().equals("")){

    rs =
    dao.searchProducts(search);

}
else if(category != null &&
!category.trim().equals("")){

    rs =
    dao.getProductsByCategory(category);

}
else{

    rs =
    dao.getAllProducts();
}

while(rs.next()){

%>

<div class="col-md-4 mb-4">

<div class="product-card">

<img src="<%=rs.getString("image_url")%>"
class="img-fluid"
alt="Product">

<h3 class="mt-3">
<%=rs.getString("product_name")%>
</h3>

<h4 class="text-success fw-bold">
&#8377;<%=String.format("%.0f",
rs.getDouble("price"))%>
</h4>

<a href="addToCart?product=<%=rs.getString("product_name")%>&price=<%=rs.getDouble("price")%>"
class="btn btn-success">
Add To Cart
</a>

</div>

</div>

<%
}

}catch(Exception e){

out.println(
"<div class='alert alert-danger'>"
+ e.getMessage() +
"</div>");

}

%>

</div>

</div>

<footer class="bg-dark text-white text-center p-3">
© 2026 E-Commerce Project | Developed by Priyanshu|Nitin|Shubham
</footer>

</body>
</html>

