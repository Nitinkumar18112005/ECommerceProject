<%
if(session.getAttribute("admin")==null){

response.sendRedirect(
"admin_login.jsp");

return;
}
%>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
background:linear-gradient(135deg,#141e30,#243b55);
color:white;
}

.card{
border-radius:20px;
}

</style>

</head>

<body>

<div class="container mt-5">

<h1 class="text-center mb-5">
Admin Dashboard
</h1>

<%

int totalProducts = 0;
int totalOrders = 0;
double revenue = 0;

try{

Connection con =
DBConnection.getConnection();

PreparedStatement ps1 =
con.prepareStatement(
"SELECT COUNT(*) FROM products");

ResultSet rs1 =
ps1.executeQuery();

if(rs1.next()){
totalProducts = rs1.getInt(1);
}

PreparedStatement ps2 =
con.prepareStatement(
"SELECT COUNT(*) FROM orders");

ResultSet rs2 =
ps2.executeQuery();

if(rs2.next()){
totalOrders = rs2.getInt(1);
}

PreparedStatement ps3 =
con.prepareStatement(
"SELECT SUM(total) FROM orders");

ResultSet rs3 =
ps3.executeQuery();

if(rs3.next()){
revenue = rs3.getDouble(1);
}

}catch(Exception e){
e.printStackTrace();
}

%>

<div class="row">

<div class="col-md-4">

<div class="card bg-primary text-white p-4">
<h3>Total Products</h3>
<h1><%=totalProducts%></h1>
</div>

</div>

<div class="col-md-4">

<div class="card bg-success text-white p-4">
<h3>Total Orders</h3>
<h1><%=totalOrders%></h1>
</div>

</div>

<div class="col-md-4">

<div class="card bg-danger text-white p-4">
<h3>Total Revenue</h3>
<h1>&#8377;<%=String.format("%.0f", revenue)%></h1>
</div>

</div>
</div>

<div class="col-md-4 mt-4">

<div class="card bg-warning text-dark p-4">

<h3>Average Order Value</h3>

<h1>
&#8377;<%= totalOrders > 0 ?
String.format("%.0f", revenue / totalOrders)
: 0 %>
</h1>

</div>

</div>

<div class="text-center mt-5">

<a href="addProduct.jsp"
class="btn btn-success me-2">
Add Product
</a>
<a href="manageProducts.jsp"
class="btn btn-danger me-2">
Manage Products
</a>



<a href="manageOrders.jsp"
class="btn btn-warning me-2">
Manage Orders
</a>

<a href="products.jsp"
class="btn btn-info">
Back
</a>

<a href="salesReport.jsp"
class="btn btn-dark me-2">
Sales Report
</a>

</div>

</div>

</body>
</html>