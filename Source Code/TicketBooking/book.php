<?php

include_once 'dbfun.php';
extract($_POST);

// Get seat categories and seat count from the form
$seatnums = $_POST['seatnums'];
$seatcategory = $_POST['Category'];
$selectedSeats = explode(',', $seatnums);
$selectedCategories = explode(',', $seatcategory);

// Pricing for different categories
$prices = [
    'Gold' => 500,
    'Platinum' => 350,
    'Side Box' => 200
];

// Calculate the total amount
$totalAmount = 0;
for ($i = 0; $i < count($selectedCategories); $i++) {
    $category = $selectedCategories[$i];
    if (isset($prices[$category])) {
        $totalAmount += $prices[$category];
    }
}

$link = connect();
$userid = $_SESSION["userid"];

$query = "INSERT INTO booking(cid, mid, tid, sid, bdate, seat, seatnums, Category, amount) "
    . "VALUES ('$userid', '$mid', '$tid', '$sid', '$bdate', '".count($selectedSeats)."', '$seatnums', '$seatcategory', '$totalAmount')";

mysqli_query($link, $query) or die("Error " . mysqli_error($link));

$_SESSION["msg"] = "Booking successful.";
$bid = mysqli_insert_id($link);

header("Location: payment.php?id=$bid");
?>
