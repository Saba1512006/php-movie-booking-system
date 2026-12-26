<?php

include_once 'dbfun.php';

extract($_POST);

$link = connect();

// Check if the user is already registered
if (countifrecords("users", "userid='$email'") == 1) {
    $_SESSION["msg"] = "Email is already registered";
    header("location: registration.php");
    exit();
}

// Hash the password using MD5 before inserting into the database
$hashedPwd = md5($pwd);

// Insert user details into the customers table
$query = "INSERT INTO customers(uname, email, phone, gender) VALUES ('$uname', '$email', '$phone', '$gender')";
mysqli_query($link, $query) or die("Error: " . mysqli_error($link));

// Insert the user credentials into the users table
$query = "INSERT INTO users(userid, uname, pwd, role) VALUES ('$email', '$uname', '$pwd', 'customer')";
mysqli_query($link, $query) or die("Error: " . mysqli_error($link));

// Set session variables for the newly registered user
$_SESSION["userid"] = $email;
$_SESSION["uname"] = $uname;
$_SESSION["pwd"] = $pwd;
$_SESSION["role"] = "customer";

// Redirect to the home page
header("location: index.php");
?>
