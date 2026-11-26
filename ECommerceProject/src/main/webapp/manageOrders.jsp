<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Manage Orders</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<h2 class="text-center mb-4">
Manage Orders
</h2>

<table class="table table-bordered">

<tr>

<th>ID</th>
<th>Customer</th>
<th>Product</th>
<th>Quantity</th>
<th>Status</th>
<th>Action</th>

</tr>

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

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("customer_name")%></td>

<td><%=rs.getString("product_name")%></td>

<td><%=rs.getInt("quantity")%></td>

<td><%=rs.getString("status")%></td>

<td>

<a href="updateStatus?id=<%=rs.getInt("id")%>&status=Shipped"
class="btn btn-warning btn-sm">
Shipped
</a>

<a href="updateStatus?id=<%=rs.getInt("id")%>&status=Delivered"
class="btn btn-success btn-sm">
Delivered
</a>

</td>

</tr>

<%
}

}catch(Exception e){

out.println(e.getMessage());

}
%>

</table>

<a href="admin.jsp"
class="btn btn-primary">
Back
</a>

</div>

</body>
</html>