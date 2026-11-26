<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Checkout</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{

background:linear-gradient(135deg,#141e30,#243b55);

font-family:Arial,sans-serif;

color:white;

}

.form-box{

background:#34445c;

padding:40px;

border-radius:25px;

box-shadow:0 0 20px rgba(0,0,0,0.4);

animation:fadeIn 1s ease;

}

.form-control{

height:50px;

border-radius:10px;

}

.btn-success{

height:50px;

font-size:20px;

font-weight:bold;

border-radius:10px;

transition:0.3s;

}

.btn-success:hover{

transform:scale(1.03);

}

.success-msg{

margin-top:25px;

font-size:22px;

font-weight:bold;

color:#90ee90;

}

@keyframes fadeIn{

from{

opacity:0;

transform:translateY(-30px);

}

to{

opacity:1;

transform:translateY(0);

}

}

</style>

</head>

<body>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-md-6">

<div class="form-box">

<h2 class="text-center mb-4">
Checkout
</h2>

<form action="placeOrder" method="post">

<input type="text"
name="name"
class="form-control mb-3"
placeholder="Enter Full Name"
required>

<input type="text"
name="address"
class="form-control mb-3"
placeholder="Enter Address"
required>

<input type="tel"
name="phone"
class="form-control mb-3"
placeholder="Enter Mobile Number"
pattern="[0-9]{10}"
required>

<select name="payment"
class="form-control mb-3">

<option>
Cash On Delivery
</option>

<option>
UPI Payment
</option>

<option>
Credit Card
</option>

</select>

<button type="submit"
class="btn btn-success w-100">

Place Order

</button>

</form>



</div>

</div>

</div>

</div>

</body>
</html>