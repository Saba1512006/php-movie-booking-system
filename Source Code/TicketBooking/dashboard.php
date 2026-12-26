<?php include_once 'dbfun.php'; ?>
<?php include_once 'dheader.php'; ?>

<!-- Google Fonts Link -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<!-- Google Material Icons Link -->
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
    /* Enhanced Dashboard Heading */
    .heading {
        font-family: 'Poppins', sans-serif;
        font-weight: 600;
        font-size: 36px;
        text-align: center;
        margin-top: 20px;
        margin-bottom: 30px;
        color: #333;
    }
    /* Card Styles */
    .card {
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        transition: transform 0.2s ease-in-out;
    }
    .card:hover {
        transform: scale(1.05);
    }
    /* Icon Styles */
    .icon {
        font-size: 50px;
        color: white;
        margin-top: 10px;
    }
    .card h4 {
        font-family: 'Poppins', sans-serif;
        font-weight: 600;
        margin-top: 10px;
    }
</style>

<div class="container">
    <h2 class="heading">Owner Dashboard</h2>
    <div class="container">
        <div class="row">
            <!-- Theaters Card -->
            <div class="col-sm-3 mb-4 text-center">
                <a href="theatres.php">
                    <div class="card bg-danger py-3">
                        <i class="material-icons icon">theaters</i>
                        <h4 style="color:white; padding:7px">Theaters</h4>
                        <h4 style="color:white; padding:7px"><?= countrecords("theatre") ?></h4>
                    </div>
                </a>
            </div>
            <!-- Movies Card -->
            <div class="col-sm-3 mb-4 text-center">
                <a href="movies.php">
                    <div class="card bg-danger py-3">
                        <i class="material-icons icon">movie</i>
                        <h4 style="color:white; padding:7px">Movies</h4>
                        <h4 style="color:white; padding:7px"><?= countrecords("movie") ?></h4>
                    </div>
                </a>
            </div>
            <!-- Customers Card -->
            <div class="col-sm-3 mb-4 text-center">
                <a href="customers.php">
                    <div class="card bg-danger py-3">
                        <i class="material-icons icon">person</i>
                        <h4 style="color:white; padding:7px">Customers</h4>
                        <h4 style="color:white; padding:7px"><?= countrecords("customers") ?></h4>
                    </div>
                </a>
            </div>
            <!-- Bookings Card -->
            <div class="col-sm-3 mb-4 text-center">
                <a href="bookings.php">
                    <div class="card bg-danger py-3">
                        <i class="material-icons icon">event</i>
                        <h4 style="color:white; padding:7px">Bookings</h4>
                        <h4 style="color:white; padding:7px"><?= countrecords("booking") ?></h4>
                    </div>
                </a>
            </div>
        </div>
    </div>
</div>

