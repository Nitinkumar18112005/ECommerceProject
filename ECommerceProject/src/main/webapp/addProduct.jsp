<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Add Product</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body>

<div class="container mt-5">

<h2 class="text-center">
Add Product
</h2>

<form action="addProduct" method="post">

<div class="mb-3">

<label>Product Name</label>

<input type="text"
name="productName"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Price</label>

<input type="number"
name="price"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Image URL</label>

<input type="text"
name="imageUrl"
class="form-control"
required>

</div>

<div class="mb-3">

<label>Category</label>

<select name="category"
class="form-control">

<option>Electronics</option>
<option>Fashion</option>
<option>Sports</option>
<option>Home</option>

</select>

</div>

<button class="btn btn-success">
Add Product
</button>

</form>

</div>

</body>
</html>