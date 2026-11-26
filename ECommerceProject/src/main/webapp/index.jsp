<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>E-Commerce Website</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}

body{

height:100vh;

display:flex;

justify-content:center;

align-items:center;

background:linear-gradient(135deg,#0f172a,#1e3a5f);

overflow:hidden;

position:relative;

}

/* Floating Text */

.icon{

position:absolute;

font-size:40px;

font-weight:bold;

color:rgba(255,255,255,0.15);

animation:floatText 6s infinite ease-in-out;

}

.icon1{

top:8%;
left:8%;

}

.icon2{

bottom:10%;
left:12%;

}

.icon3{

top:15%;
right:12%;

}

.icon4{

bottom:12%;
right:10%;

}

@keyframes floatText{

0%{
transform:translateY(0px);
}

50%{
transform:translateY(-20px);
}

100%{
transform:translateY(0px);
}

}

/* Main Box */

.welcome-box{

width:900px;

padding:60px;

background:rgba(255,255,255,0.08);

backdrop-filter:blur(15px);

border-radius:30px;

text-align:center;

box-shadow:
0 0 30px rgba(0,255,255,0.3),
0 0 60px rgba(0,255,255,0.2);

animation:glowBox 3s infinite alternate;

z-index:2;

}

@keyframes glowBox{

from{

box-shadow:
0 0 25px rgba(0,255,255,0.3);

}

to{

box-shadow:
0 0 60px rgba(0,255,255,0.8);

}

}

/* Heading */

.typing{

font-size:65px;

font-weight:bold;

color:white;

margin-bottom:20px;

animation:zoomText 2s infinite alternate;

}

@keyframes zoomText{

from{

transform:scale(1);

}

to{

transform:scale(1.05);

}

}

/* Subtitle */

.subtitle{

font-size:26px;

color:#dcdcdc;

margin-bottom:40px;

}

/* Buttons */

.btn-custom{

padding:14px 45px;

font-size:22px;

font-weight:bold;

border-radius:12px;

margin:10px;

transition:0.4s;

}

.btn-custom:hover{

transform:translateY(-5px) scale(1.05);

box-shadow:0 0 20px rgba(255,255,255,0.5);

}

/* Footer */

.footer{

margin-top:35px;

font-size:18px;

color:#d0d0d0;

}

</style>

</head>

<body>

<!-- Floating Words -->

<div class="icon icon1">
SHOP
</div>

<div class="icon icon2">
BUY
</div>

<div class="icon icon3">
PAY
</div>

<div class="icon icon4">
DEAL
</div>

<!-- Main Content -->

<div class="welcome-box">

<h1 class="typing">
E-Commerce Website
</h1>

<p class="subtitle">
Shop Smart | Shop Easy | Shop Online
</p>

<a href="login.jsp"
class="btn btn-primary btn-custom">
Login
</a>

<a href="register.jsp"
class="btn btn-success btn-custom">
Register
</a>

<div class="footer">

Copyright 2026 | E-Commerce Project

<br>

Developed by Priyanshu|Nitin|Shubham

</div>

</div>

</body>
</html>