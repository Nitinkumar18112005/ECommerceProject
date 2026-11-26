<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<%
int id =
Integer.parseInt(
request.getParameter("id"));

Connection con =
DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM products WHERE id=?");

ps.setInt(1,id);

ResultSet rs =
ps.executeQuery();

rs.next();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Product</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<h2>Edit Product</h2>

<form action="updateProduct"
method="post">

<input type="hidden"
name="id"
value="<%=rs.getInt("id")%>">

<div class="mb-3">

<label>Product Name</label>

<input type="text"
name="productName"
class="form-control"
value="<%=rs.getString("product_name")%>">

</div>

<div class="mb-3">

<label>Price</label>

<input type="number"
name="price"
class="form-control"
value="<%=rs.getDouble("price")%>">

</div>

<div class="mb-3">

<label>Image URL</label>

<input type="text"
name="imageUrl"
class="form-control"
value="<%=rs.getString("image_url")%>">

</div>

<div class="mb-3">

<label>Category</label>

<input type="text"
name="category"
class="form-control"
value="<%=rs.getString("category")%>">

</div>

<button class="btn btn-success">
Update Product
</button>

</form>

</div>

</body>
</html>