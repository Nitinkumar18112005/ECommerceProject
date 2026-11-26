<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>My Orders</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
background:linear-gradient(135deg,#141e30,#243b55);
color:white;
}

.table{
border-radius:10px;
overflow:hidden;
}

</style>

</head>

<body>

<div class="container mt-5">

<h1 class="text-center mb-4">
My Orders
</h1>

<table class="table table-dark table-striped">

<thead>

<tr>

<th>Product</th>
<th>Price</th>
<th>Quantity</th>
<th>Total</th>
<th>Status</th>

</tr>

</thead>

<tbody>

<%

try{

Connection con =
DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM orders");

ResultSet rs =
ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>
<%=rs.getString("product_name")%>
</td>

<td>
&#8377;<%=String.format("%.0f",
rs.getDouble("price"))%>
</td>

<td>
<%=rs.getInt("quantity")%>
</td>

<td>
&#8377;<%=String.format("%.0f",
rs.getDouble("total"))%>
</td>

<td>

<%

String status =
rs.getString("status");

if(status == null){

status = "Pending";
}

%>

<span class="badge bg-success">
<%=status%>
</span>

</td>

</tr>

<%
}

}catch(Exception e){

out.println(
"<tr><td colspan='5'>"+
e.getMessage()+
"</td></tr>");

}
%>

</tbody>

</table>

<div class="text-center">

<a href="products.jsp"
class="btn btn-primary">
Continue Shopping
</a>

</div>

</div>

</body>
</html>