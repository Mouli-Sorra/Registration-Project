<!DOCTYPE html>
<html>
<head>
<title>Success</title>

<style>
body{
    font-family: Arial;
    background: linear-gradient(135deg,#ff9966,#ff5e62);
    height:100vh;
    margin:0;
    display:flex;
    justify-content:center;
    align-items:center;
}
.card{
    background:white;
    padding:40px;
    border-radius:16px;
    text-align:center;
    box-shadow:0 20px 40px rgba(0,0,0,.3);
    animation:pop 0.8s ease;
}
h2{
    color:#ff5e62;
}
button{
    padding:12px 25px;
    background:#ff5e62;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
}
button:hover{
    background:#ff9966;
    transform:scale(1.05);
}
@keyframes pop{
    from{transform:scale(0.8);opacity:0;}
    to{transform:scale(1);opacity:1;}
}
</style>

</head>
<body>

<div class="card">
<h2>🎉 Registration Successful!</h2>
<p>Your account is ready</p>
<a href="login.html"><button>Go to Login</button></a>
</div>

</body>
</html>
