<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>E-Commerce Login</title>

<link href=
"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{

margin:0;
padding:0;

height:100vh;

display:flex;

justify-content:center;

align-items:center;

background:linear-gradient(135deg,#0f172a,#1e3a5f);

font-family:Arial, sans-serif;

overflow:hidden;

position:relative;

}

/* LOGIN BOX */

.login-box{

width:450px;

padding:40px;

background:rgba(255,255,255,0.1);

backdrop-filter:blur(10px);

border-radius:25px;

box-shadow:0 0 30px rgba(0,0,0,0.5);

animation:fadeIn 1.5s ease;

z-index:10;

}

/* TITLE */

.login-box h2{

text-align:center;

color:white;

font-size:52px;

margin-bottom:35px;

font-weight:bold;

}

/* INPUT */

.form-control{

height:60px;

border-radius:15px;

font-size:20px;

padding-left:20px;

border:none;

}

/* BUTTON */

.btn-login{

height:60px;

border-radius:15px;

font-size:24px;

font-weight:bold;

transition:0.4s;

border:none;

}

.btn-login:hover{

transform:scale(1.05);

background:#00c853;

}

/* ANIMATION */

@keyframes fadeIn{

from{

opacity:0;

transform:translateY(-50px);

}

to{

opacity:1;

transform:translateY(0);

}

}

/* SMILEY CIRCLE */

.circle{

position:absolute;

border-radius:50%;

background:rgba(255,255,255,0.1);

display:flex;

justify-content:center;

align-items:center;

animation:move 6s infinite ease-in-out;

}

/* TOP LEFT */

.circle1{

width:220px;

height:220px;

top:40px;

left:40px;

}

/* BOTTOM RIGHT */

.circle2{

width:260px;

height:260px;

bottom:30px;

right:40px;

}

/* SMILE FACE */

.smile-eye{

width:18px;

height:18px;

background:white;

border-radius:50%;

position:absolute;

top:70px;

}

/* LEFT EYE */

.left-eye{

left:65px;

}

/* RIGHT EYE */

.right-eye{

right:65px;

}

/* MOUTH */

.smile-mouth{

width:100px;

height:50px;

border:8px solid white;

border-top:none;

border-left:none;

border-right:none;

border-radius:0 0 90px 90px;

position:absolute;

bottom:60px;

left:50%;

transform:translateX(-50%);

}

/* FLOAT ANIMATION */

@keyframes move{

0%{

transform:translateY(0px);

}

50%{

transform:translateY(20px);

}

100%{

transform:translateY(0px);

}

}

</style>

</head>

<body>

<!-- TOP SMILE -->

<div class="circle circle1">

<div class="smile-eye left-eye"></div>

<div class="smile-eye right-eye"></div>

<div class="smile-mouth"></div>

</div>

<!-- BOTTOM SMILE -->

<div class="circle circle2">

<div class="smile-eye left-eye"></div>

<div class="smile-eye right-eye"></div>

<div class="smile-mouth"></div>

</div>

<!-- LOGIN BOX -->

<div class="login-box">

<h2>
E-Commerce Login
</h2>

<form action="login" method="post">

<input type="email"
name="email"
placeholder="Enter Email"
class="form-control mb-4"
required>

<input type="password"
name="password"
placeholder="Enter Password"
class="form-control mb-4"
required>

<button type="submit"
class="btn btn-success w-100 btn-login">

Login

</button>

</form>

</div>

</body>
</html>