<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Shopping Cart</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
    background:linear-gradient(135deg,#141e30,#243b55);
    color:white;
    min-height:100vh;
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
Shopping Cart
</h1>

<table class="table table-dark table-striped">

<thead>

<tr>

<th>Product</th>

<th>Price</th>

<th>Quantity</th>

<th>Total</th>

<th>Action</th>

</tr>

</thead>

<tbody>

<%

double grandTotal = 0;

try{

    Connection con =
            DBConnection.getConnection();

    PreparedStatement ps =
            con.prepareStatement(
            "SELECT * FROM cart");

    ResultSet rs =
            ps.executeQuery();

    while(rs.next()){

        int id =
                rs.getInt("id");

        String product =
                rs.getString("product_name");

        double price =
                rs.getDouble("price");

        int quantity =
                rs.getInt("quantity");

        double total =
                rs.getDouble("total");

        grandTotal += total;

%>

<tr>

<td><%= product %></td>

<td>
&#8377;<%= String.format("%.0f", price) %>
</td>

<td>

<a href="decreaseQty?id=<%= id %>"
class="btn btn-warning btn-sm">
-
</a>

<span class="mx-2">
<%= quantity %>
</span>

<a href="increaseQty?id=<%= id %>"
class="btn btn-success btn-sm">
+
</a>

</td>

<td>
&#8377;<%= String.format("%.0f", total) %>
</td>

<td>

<a href="removeCart?id=<%= id %>"
class="btn btn-danger btn-sm">
Remove
</a>

</td>

</tr>

<%

    }

}catch(Exception e){

    out.println(
    "<tr><td colspan='5'>Error : "
    + e.getMessage() +
    "</td></tr>");
}

%>

</tbody>

</table>

<div class="text-center mt-4">

<h3>
Grand Total :
&#8377;<%= String.format("%.0f", grandTotal) %>
</h3>

<a href="checkout.jsp"
class="btn btn-success mt-3">
Proceed To Checkout
</a>

</div>

</div>

</body>
</html>