<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sales Report</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>
<body>

<div class="container mt-5">

<h2 class="text-center">
Sales Report
</h2>

<table class="table table-bordered mt-4">

<tr>
<th>Product</th>
<th>Total Sold</th>
<th>Revenue</th>
</tr>

<%

try{

Connection con =
DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(

"SELECT product_name,SUM(quantity) qty,SUM(total) revenue FROM orders GROUP BY product_name ORDER BY qty DESC"

);

ResultSet rs =
ps.executeQuery();

while(rs.next()){
	

%>

<tr>

<td><%=rs.getString("product_name")%></td>

<td><%=rs.getInt("qty")%></td>

<td>
&#8377;<%=String.format("%,.0f",
rs.getDouble("revenue"))%>
</td>

</tr>

<%
}

}catch(Exception e){

out.println(e.getMessage());

}
%>

</table>

</div>

</body>
</html>