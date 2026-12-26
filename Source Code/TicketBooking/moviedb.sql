-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 11, 2024 at 02:11 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `moviedb`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `bid` int(11) NOT NULL,
  `cid` varchar(50) NOT NULL,
  `mid` int(11) NOT NULL,
  `tid` int(11) NOT NULL,
  `sid` int(11) NOT NULL,
  `bdate` date NOT NULL,
  `seat` int(11) NOT NULL,
  `seatnums` varchar(50) NOT NULL,
  `amount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `uname` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `gender` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `uname`, `email`, `phone`, `gender`) VALUES
(1, 'Customer 2', 'customer2@example.com', '0300000001', 'Male'),
(2, 'Customer 1', 'customer1@example.com', '0300000002', 'female');

-- --------------------------------------------------------

--
-- Table structure for table `enquiry`
--

CREATE TABLE `enquiry` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `query` varchar(1000) NOT NULL,
  `edate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enquiry`
--

INSERT INTO `enquiry` (`id`, `name`, `subject`, `email`, `phone`, `query`, `edate`) VALUES
(1, 'Customer 1', 'Show times', 'customer1@example.com', '0300000001', 'When does the next show start?', '2024-10-07 04:01:02');

-- --------------------------------------------------------

--
-- Table structure for table `movie`
--

CREATE TABLE `movie` (
  `mid` int(11) NOT NULL,
  `mname` varchar(100) NOT NULL,
  `reldate` date NOT NULL,
  `director` varchar(100) NOT NULL,
  `actor` varchar(100) NOT NULL,
  `actress` varchar(100) NOT NULL,
  `trailer` varchar(255) NOT NULL,
  `poster` varchar(100) NOT NULL,
  `descr` varchar(255) NOT NULL,
  `banner` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie`
--

INSERT INTO `movie` (`mid`, `mname`, `reldate`, `director`, `actor`, `actress`, `trailer`, `poster`, `descr`, `banner`) VALUES
(101, 'Jurassic World 2', '2019-10-16', 'J. A. Bayona', 'Chris Pratt', 'Bryce Dallas Howard', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/vn9mMeWcgoM\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/101.jpg', 'After a volcano eruption proves to be a threat for the dinosaurs', 'banners/101.jpg'),
(102, 'Stuart', '2002-09-04', 'Rob Minkof', 'Rat Isabella Sermon ', 'A Sparrow Zia', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/IDbsJeOgItw\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/102.jpg', 'Funny and full of comedy of a rat named Stuart adopted by a family and a sparrow.', 'banners/102.jpg'),
(103, 'Iron Man 3', '2013-05-17', 'Shane Black', 'Robert Downey Jr.,  Don Cheadle', 'Gwyneth Paltrow', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/oYSD2VQagc4\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/103.jpg', ' own instincts as he embarks on a journey of retribution.', 'banners/103.jpg'),
(104, 'Terminator', '2019-09-01', 'Alen Tailer', 'Arnold Schwarzenegger, ', ' Linda Hamilton', '<iframe width=\"861\" height=\"538\" src=\"https://www.youtube.com/embed/k64P4l2Wmeg\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/104.jpg', 'When an advanced Terminator is sent into the past, a cyborg and a seasoned female warrior ', 'banners/104.jpg'),
(105, 'X men', '2000-02-24', 'Bryan Singer', 'Hugh Jackman, Patrick Stewart', 'Ian Mckellen', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/VNxwlx6etXI\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/105.jpg', 'X-Men is an American superhero film series based on the Marvel Comics superhero team of the same name.', 'banners/105.jpg'),
(106, 'Jumanji', '2019-12-13', 'Jake Kasdan', 'Serdarius Blain, Alex Wolff, Karen Gillan', 'Serdarius Blain', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/rBxcF-r9Ibs\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/106.jpg', 'When Spencer goes missing, his group of friends return to Jumanji to travel unexplored territories', 'banners/106.jpg'),
(107, 'Bahubali', '2015-07-10', 'SS Rajamouli', 'Prabhas, Rana Daggubati,', 'Anushka Shetty', '<iframe width=\"861\" height=\"538\" src=\"https://www.youtube.com/embed/sOEg_YZQsTI\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/107.jpg', 'In the kingdom of Mahishmati, Shivudu falls in love with a young warrior woman.', 'banners/107.jpg'),
(110, 'Super Man', '2019-11-29', 'Jake Kasdan', 'Henry Cavill, Amy Adams, Michael Shannon', 'Not Know', '<iframe width=\"871\" height=\"490\" src=\"https://www.youtube.com/embed/T6DJcgm3wNY\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/110.jpg', 'Superman is a superhero who appears in American comic books published by DC Comics.', 'banners/110.jpg'),
(111, 'Ghost Rider', '2020-09-18', 'Mark Steven Johnson', 'Nicolas Cage thomas', 'Eva Mendes', '<iframe width=\"1045\" height=\"496\" src=\"https://www.youtube.com/embed/tp12CD2A4NA\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/111.jpg', 'Ghost Rider.\" Long ago, superstar motorcycle stunt rider Johnny Blaze made a deal with the devil to protect ', 'banners/111.jpg'),
(112, 'FAST', '2021-10-10', 'Warner Chappell', 'John Cena, Vin Deisel', 'Katrina Kaif', '<iframe width=\"962\" height=\"541\" src=\"https://www.youtube.com/embed/e6wKl22ph4A\" title=\"YouTube video player\" frameborder=\"0\" allow=\"accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/112.jpg', 'Dominic Toretto is forced to put his retirement on hold when Cipher, the dangerous cyberterrorist', 'banners/112.jpg'),
(113, 'San Andreas', '2015-12-23', 'Brad Peyton', ' Dwayne Johnson', 'Alexandra Daddario', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/23VflsU3kZE?si=N6gRh3tfqz13oPVx\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/113.jpg', 'Following a massive earthquake, Ray, a rescue-chopper pilot.', 'banners/113.jpg'),
(114, 'Terrifier', '2024-10-11', 'Damien Leone', 'David Howard Thornton', 'Lauren LaVera', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/zaPcin5knJk?si=TqzmHfFVL0DHlkj5\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/114.jpg', 'Art returns, determined to turn their holiday cheer into a new nightmare.', 'banners/114.jpg'),
(115, 'World War Z', '2013-06-28', 'Marc Forster', 'Gerry Lane', 'Karin Lane, Zia Rodriguez', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/Md6Dvxdr0AQ?si=jUUodKaUdiv7tNoQ\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/115.jpg', 'an ex-United Nations employee, finds himself in a race against time as he investigates a threatening virus', 'banners/115.jpg'),
(116, 'Mission', '2023-08-12', 'Christopher McQuarrie', 'Ethan Hunt Hicks', 'Grace lsa Faust', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/avz06PDqDbM?si=Jb9-K35-qP2g3hKz\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/116.jpg', 'Ethan Hunt and the IMF team must track down a terrifying new weapon that threatens all of humanity if it falls into the wrong hands. ', 'banners/116.jpg'),
(117, 'Flight World War II', '2005-07-02', 'Emile Edwin Smith', 'William Strong', 'Richard Kingsley', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/GgRBVDzITNE?si=8w_-2btREcNHDDPT\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/117.jpg', 'A commercial aeroplane full of passengers flies through a storm which appears out of nowhere and is transported to France in 1940 during World War II.', 'banners/117.jpg'),
(118, 'inception', '2010-09-11', 'Christopher Nolan', 'Leonardo DiCaprio', 'Elliot Page Ariadne', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/YoHD9XEInc0?si=jNmOSlpkNiqWEiZm\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/118.jpg', 'Cobb steals information from his targets by entering their dreams. ', 'banners/118.jpg'),
(119, 'Interstellar', '2014-10-26', ' Christopher Nolan', 'Matthew McConaughey', 'Dr. Amelia Brand', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/zSWdZVtXT7E?si=R-ZjLdTn7Fe7M8nG\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/119.jpg', 'When Earth becomes uninhabitable in the future, a farmer and ex-NASA pilot, J', 'banners/119.jpg'),
(120, 'Killer Heat', '2024-09-26', 'Philippe Lacote', 'Joseph Gordon-Levitt', 'Penelope Vardakis', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/ADGSIaE6nzE?si=H_ZMkOjNM9iqWHU1\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/120.jpg', 'On a remote Greek island, twin brothers find themselves entangled in a tumultuous love triangle.', 'banners/120.jpg'),
(121, 'The Dark Knight', '2008-10-10', 'Christopher Nolan', 'Bruce Wayne / Batman', 'Maggie Gyllenhaal', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/EXeTwQWrcwY?si=GSCK_waw-E9nM_yM\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/121.jpg', 'Batman has a new foe, the Joker, who is an accomplished criminal hell-bent on decimating Gotham City.', 'banners/121.jpg'),
(122, 'THE BATMAN', '2022-03-04', 'Warner Bros', 'Robert Pattinsonyana', 'Zoe Kravitz', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/-FZ-pPFAjYY?si=hUNJHPMsQwzK0Vmi\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/122.jpg', 'A reboot of the Batman franchise, focused on a younger Bruce Wayne.', 'banners/122.jpg'),
(123, 'AVENGERS ENDGAME', '2019-04-26', 'Marvel Studios', 'Robert Downey Jr.', 'Chris Evans Rami', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/TcMBFSGVi1c?si=R26i5D7NQK4CuYvm\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/123.jpg', 'The final battle to undo the damage caused by Thanos in Infinity War.', 'banners/123.jpg'),
(124, 'JOKER', '2019-10-04', 'Warner Bros', 'Joaquin Phoenix', 'Bryce Elle Howard', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/zAGVQLHvwOY?si=EvF2-A5UwS8d-OYI\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/124.jpg', 'A psychological thriller about the origin story of the iconic Batman villain.', 'banners/124.jpg'),
(125, 'DUNE', '2021-10-22', 'Warner Bros', 'Timothee Chalamet, Rebecca Ferguson', ' Zendaya', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/n9xhJrPXop4?si=67eqyz2t8BG0cgID\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/125.jpg', 'A young man must navigate political intrigue on a desert planet.', 'banners/125.jpg'),
(126, 'BLACK WIDOW', '2021-07-09', 'Marvel Studios', 'Scarlett Johansson, Florence Pugh', 'Rami', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/RxAtuMu_ph4?si=-Bcs2ItB1ThOm66W\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/126.jpg', 'Natasha Romanoff confronts her dark past in this spy-action thriller.', 'banners/126.jpg'),
(127, 'THE SUICIDE SQUAD', '2021-08-06', 'Warner Bros', 'Margot Robbie, Idris Elba', 'Emmanuelle Beart', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/eg5ciqQzmK0?si=hgZqvDcDvPeHnkeI\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/127.jpg', 'A team of antiheroes embarks on a dangerous mission to save the world.', 'banners/127.jpg'),
(128, 'Dolittle', '2000-03-05', ' Stephen Gaghan.', 'Dr. John Dolittle', 'Antonio Banderas ', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/FEf412bSPLs?si=UNbDzhgjF5Pe4l5Q\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/128.jpg', 'A physician, who can speak with animals, is summoned by the queen to find a cure for her life-threatening disease.', 'banners/128.jpg'),
(129, 'Supernatural', '2005-09-15', 'Robert Singer', 'Jared Padalecki ', 'Misha Collins', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/t-775JyzDTk?si=-ZagrTMJQ26r0CkP\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/129.jpg', 'When a woman mysteriously dies due to a supernatural event', 'banners/129.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `review_table`
--

CREATE TABLE `review_table` (
  `review_id` int(11) NOT NULL,
  `user_name` varchar(200) NOT NULL,
  `user_rating` int(1) NOT NULL,
  `user_review` text NOT NULL,
  `datetime` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `review_table`
--

INSERT INTO `review_table` (`review_id`, `user_name`, `user_rating`, `user_review`, `datetime`) VALUES
(0, 'Visitor 1', 3, 'ad', 1727860664),
(0, 'Visitor 2', 3, 'ad', 1727861435),
(0, 'Visitor 3', 3, 'fk', 1727861450),
(0, 'Visitor 4', 5, 'j', 1727861465),
(0, 'Visitor 5', 5, 'j', 1727861473),
(0, 'Visitor 6', 5, 'j', 1727861476),
(0, 'Visitor 7', 2, 'SAA', 1727864855),
(0, 'Visitor 8', 5, '12345', 1727868860),
(0, 'Visitor 9', 3, 'aaaaaa', 1727870023),
(0, 'Visitor 10', 4, '0000', 1727870133),
(0, 'Visitor 11', 5, 'qweqewq', 1727878539),
(0, 'Visitor 12', 3, 'wewrw', 1727880325);

-- --------------------------------------------------------

--
-- Table structure for table `shows`
--

CREATE TABLE `shows` (
  `id` int(11) NOT NULL,
  `showname` varchar(50) NOT NULL,
  `showtime` varchar(10) NOT NULL,
  `endtime` varchar(10) NOT NULL,
  `amount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shows`
--

INSERT INTO `shows` (`id`, `showname`, `showtime`, `endtime`, `amount`) VALUES
(1, 'First Show', '09:00', '11:00', 100),
(2, 'Matinee Show', '12:00', '1:00', 120),
(4, 'Noon Show', '14:00', '16:00', 50),
(5, 'Night Show', '21:00', '23:00', 120),
(6, 'My Show', '10:00', '12:00', 60);

-- --------------------------------------------------------

--
-- Table structure for table `theatre`
--

CREATE TABLE `theatre` (
  `tid` int(11) NOT NULL,
  `tname` varchar(50) NOT NULL,
  `location` varchar(50) NOT NULL,
  `seats` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `theatre`
--

INSERT INTO `theatre` (`tid`, `tname`, `location`, `seats`) VALUES
(9, 'Saddar', 'Saddar Karachi', 180),
(10, 'Nueplex Cinema', 'Khayaban-e-Shaheen D.H.A', 200),
(11, 'Cinepax Cinema', 'Block 9 Clifton', 100),
(12, 'Mega Multiplex Cinema', 'Millenium Mall karachi', 300),
(13, 'Liberty Cinema', 'Nazimabad', 110),
(14, 'Metro Cinema', 'Orangi', 400),
(15, 'Musarrat Cinema', 'Nazimabad', 500);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `userid` varchar(30) NOT NULL,
  `uname` varchar(50) NOT NULL,
  `pwd` varchar(20) NOT NULL,
  `role` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userid`, `uname`, `pwd`, `role`) VALUES
('admin', 'Administrator', 'demo1234', 'admin'),
('customer1@example.com', 'Customer 1', 'demo1234', 'customer'),
('customer2@example.com', 'Customer 2', 'demo1234', 'customer');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`bid`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enquiry`
--
ALTER TABLE `enquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movie`
--
ALTER TABLE `movie`
  ADD PRIMARY KEY (`mid`);

--
-- Indexes for table `shows`
--
ALTER TABLE `shows`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `theatre`
--
ALTER TABLE `theatre`
  ADD PRIMARY KEY (`tid`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `bid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shows`
--
ALTER TABLE `shows`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `theatre`
--
ALTER TABLE `theatre`
  MODIFY `tid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
