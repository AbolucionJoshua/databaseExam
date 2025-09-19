<?php

$conn = mysqli_connect("localhost","root","","payrollsystem");
if(!$conn){
    die("connection failed");
}

$username = $_POST['username'];
$password = $_POST['password'];


$sql = "SELECT * FROM employees WHERE username='$username' AND password='$password'";
$result = mysqli_query($conn,$sql);

if(mysqli_num_rows($result) > 0 ){
    echo"success";
    exit();

 } else {

    echo"failed";
}

   echo_close($conn);
?>