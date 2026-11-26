<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Manage Products</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<h2 class="text-center mb-4">
Manage Products
</h2>

<table class="table table-bordered">

<tr>

<th>ID</th>
<th>Product</th>
<th>Price</th>
<th>Category</th>
<th>Action</th>

</tr>

<%

try{

Connection con =
DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM products");

ResultSet rs =
ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("product_name")%></td>

<td>&#8377;<%=String.format("%.0f", rs.getDouble("price"))%></td>

<td><%=rs.getString("category")%></td>

<td>

<a href="editProduct.jsp?id=<%=rs.getInt("id")%>"
class="btn btn-primary btn-sm">
Edit
</a>

<a href="deleteProduct?id=<%=rs.getInt("id")%>"
class="btn btn-danger btn-sm">
Delete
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