<?php
include_once 'dbfun.php';
$rows = ['A', 'B', 'C', 'D', 'E', 'F'];
$gold_rows = ['A', 'B', 'C']; // Rows A to C are Gold
$platinum_rows = ['D', 'E'];  // Rows D to E are Platinum
$side_box_row = ['F'];
extract($_POST);
$booked = [];
foreach (findall("booking", "mid='$mid' and bdate='$bdate' and tid='$tid' and sid='$sid'") as $r) {
    foreach (preg_split("[,]", $r["seatnums"]) as $s) {
        $booked[] = $s;
    }
}
$mname = single("movie", "mid='$mid'")["mname"];
$tname = single("theatre", "tid='$tid'")["tname"];
$s = single("shows", "id='$sid'");
$sname = $s["showname"] . " - " . $s["showtime"];
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="css/movie.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" href="assets/css/style-starter.css">
    <title>Movie Seat Booking</title>
    <style>
        body {
            background-color: #242333;
            color: #fff;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            font-family: 'Lato', sans-serif;
            margin: 0;
        }

        input,
        select {
            box-sizing: border-box;
            padding: 8px;
            width: 300px;
        }

        label {
            padding: 8px;
            display: block;
        }

        input[type='submit'] {
            width: 120px;
            margin-top: 10px;
        }

        .seat.selected {
            background-color: #76ff7b;
        }

        .seat.gold {
            background-color: #ffd700;
        }

        .seat.platinum {
            background-color: #e5e4e2;
        }

        .seat.side-box {
            background-color: #9b59b6;
        }

        .seat.occupied {
            background-color: #ff4c4c;
        }
    </style>

</head>

<body>
    <h4 style="padding-top: 40px;" class="text-center">Movie : <?= $mid ?></h4>

    <ul class="showcase" style="margin-bottom: 20px;">
        <li>
            <div class="seat gold"></div>
            <small>Gold</small>
        </li>
        <li>
            <div class="seat platinum"></div>
            <small>Platinum</small>
        </li>
        <li>
            <div class="seat side-box"></div>
            <small>Side Box</small>
        </li>
        <li>
            <div class="seat occupied"></div>
            <small>Occupied</small>
        </li>
    </ul>

    <div class="scontainer" style="width:90%;">
        <div class="left" style="width:500px;float:left;">
            <div class="screen"></div>
            <div class="row">

                <?php for ($i = 1; $i <= 8; $i++) { ?>
                    <div class="nums"><?= $i == 0 ? "" : $i ?></div>
                <?php } ?>

            </div>
            <?php
            for ($i = 0; $i < 6; $i++) {
                $row_class = in_array($rows[$i], $gold_rows) ? 'gold' : (in_array($rows[$i], $platinum_rows) ? 'platinum' : 'side-box');
                ?>
                <div class="row">
                    <span style="padding:4px;margin-top:5px;"><?= $rows[$i] ?></span>
                    <?php for ($j = 1; $j <= 8; $j++) { ?>
                        <div id="<?= "{$rows[$i]}$j" ?>"
                            class="seat <?= $row_class ?> <?= array_search("$rows[$i]$j", $booked) === false ? "" : "occupied" ?>">
                        </div>
                    <?php } ?>
                </div>
            <?php } ?>
        </div>

        <div class="right" style="width:650px;float:right">
            <form name="ff" method="POST" action="book.php">
                <input type="hidden" name="mid" value="<?= $mid ?>">
                <div class="form-group form-row">
                    <label class="col-sm-4 col-form-label">Booking Date</label>
                    <div class="col-sm-8">
                        <input type="text" readonly class="form-control" name="bdate" value="<?= $bdate ?>">
                    </div>
                </div>
                <div class="form-group form-row">
                    <label class="col-sm-4 col-form-label">Theatre Name</label>
                    <div class="col-sm-8">
                        <input type="hidden" name="tid" value="<?= $tid ?>">
                        <input type="text" readonly="readonly" class="form-control" value="<?= $tname ?>">
                    </div>
                </div>
                <div class="form-group form-row">
                    <label class="col-sm-4 col-form-label">Show Time</label>
                    <div class="col-sm-8">
                        <input type="hidden" name="sid" value="<?= $sid ?>">
                        <input type="text" readonly="readonly" class="form-control" value="<?= $sname ?>">
                    </div>
                </div>
                <div class="form-group form-row">
                    <label class="col-sm-4 col-form-label">Number of Seats</label>
                    <div class="col-sm-8">
                        <input type="number" readonly="readonly" id='count' required class="form-control" name="seats">
                    </div>
                </div>
                <div class="form-group form-row">
                    <label class="col-sm-4 col-form-label">Seat Numbers</label>
                    <div class="col-sm-8">
                        <input type="text" readonly="readonly" id="seatnums" required class="form-control"
                            name="seatnums">
                    </div>
                </div>

                <div class="form-group form-row">
                    <label class="col-sm-4 col-form-label">Seat Category</label>
                    <div class="col-sm-8">
                        <input type="text" readonly="readonly" id="Category" required class="form-control"
                            name="Category">
                    </div>
                </div>

                <input type="submit" value="Book Now" class="btn btn-primary">
            </form>
        </div>
    </div>

    <script>

    const seatCategoryInput = document.getElementById('Category');
    const seatNumsInput = document.getElementById('seatnums');
    const seats = document.querySelectorAll('.seat:not(.occupied)');
    const priceDisplay = document.getElementById('price'); // Assuming you have a place to display the price

    let selectedSeats = [];

    const prices = {
        'Gold': 500,
        'Platinum': 350,
        'Side Box': 200
    };

    seats.forEach(seat => {
        seat.addEventListener('click', () => {
            if (!seat.classList.contains('occupied')) {
                seat.classList.toggle('selected');

                const seatNum = seat.id;
                const category = seat.classList.contains('gold') ? 'Gold' :
                    seat.classList.contains('platinum') ? 'Platinum' : 'Side Box';

                if (seat.classList.contains('selected')) {
                    selectedSeats.push({ seatNum, category });
                } else {
                    selectedSeats = selectedSeats.filter(s => s.seatNum !== seatNum);
                }

                seatNumsInput.value = selectedSeats.map(s => s.seatNum).join(',');
                seatCategoryInput.value = selectedSeats.map(s => s.category).join(',');

                document.getElementById('count').value = selectedSeats.length;

                // Calculate total price based on seat categories
                const totalPrice = selectedSeats.reduce((total, seat) => {
                    return total + prices[seat.category];
                }, 0);

                priceDisplay.textContent = `Total Price: $${totalPrice}`;
            }
        });
    });
</script>

    

    <script src="js/jquery-3.5.1.js"></script>
    <script src="assets/js/bootstrap.min.js"></script>
</body>

</html>