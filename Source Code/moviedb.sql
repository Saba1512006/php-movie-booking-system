-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 29, 2024 at 01:48 PM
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
  `Category` varchar(50) NOT NULL,
  `amount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`bid`, `cid`, `mid`, `tid`, `sid`, `bdate`, `seat`, `seatnums`, `Category`, `amount`) VALUES
(1, 'customer2@example.com', 102, 2, 1, '2024-10-13', 2, 'D7,E7', 'Platinum,Platinum', 400),
(2, 'customer2@example.com', 102, 2, 1, '2024-10-13', 2, 'D8,E8', 'Platinum,Platinum', 400),
(3, 'customer2@example.com', 102, 2, 1, '2024-10-13', 2, 'C8,C7', 'Gold,Gold', 400),
(4, 'customer2@example.com', 102, 3, 1, '2024-10-13', 2, 'D7,E7', 'Platinum,Platinum', 400),
(5, 'customer3@example.com', 102, 2, 1, '2024-10-13', 2, 'B8,B7', 'Gold,Gold', 400),
(6, 'customer3@example.com', 102, 4, 1, '2024-10-13', 2, 'C7,E7', 'Gold,Platinum', 400),
(7, 'customer3@example.com', 102, 2, 1, '2024-10-13', 2, 'A5,B5', 'Gold,Gold', 400),
(8, 'customer3@example.com', 102, 2, 1, '2024-10-13', 2, 'C5,D5', 'Gold,Platinum', 400),
(9, 'customer3@example.com', 102, 5, 1, '2024-10-13', 2, 'C8,D8', 'Gold,Platinum', 400),
(10, 'customer3@example.com', 102, 2, 1, '2024-10-13', 2, 'D6,E6', 'Platinum,Platinum', 400),
(11, 'customer3@example.com', 125, 5, 1, '2024-10-13', 2, 'E8,E7', 'Platinum,Platinum', 400),
(12, 'customer3@example.com', 125, 5, 1, '2024-10-13', 7, 'D7,C7,B7,A6,B6,F6,F5', 'Platinum,Gold,Gold,Gold,Gold,Side Box,Side Box', 1400),
(14, 'customer3@example.com', 102, 2, 1, '2024-10-13', 1, 'B4', 'Gold', 300),
(15, 'customer3@example.com', 102, 2, 1, '2024-10-13', 1, 'D4', 'Platinum', 250),
(16, 'customer3@example.com', 102, 2, 1, '2024-10-13', 1, 'F4', 'Side Box', 200),
(17, 'customer3@example.com', 102, 2, 1, '2024-10-13', 3, 'A3,D3,F3', 'Gold,Platinum,Side Box', 750),
(18, 'customer3@example.com', 102, 1, 1, '2024-10-13', 3, 'C7,D7,F7', 'Gold,Platinum,Side Box', 750),
(19, 'customer3@example.com', 102, 4, 1, '2024-10-13', 2, 'B6,D6', 'Gold,Platinum', 850),
(20, 'customer2@example.com', 102, 5, 1, '2024-10-24', 3, 'A3,F3,D3', 'Gold,Side Box,Platinum', 1050),
(21, 'customer2@example.com', 102, 5, 2, '2024-10-24', 1, 'E7', 'Platinum', 350),
(22, 'customer3@example.com', 113, 4, 5, '2024-10-24', 1, 'F8', 'Side Box', 200),
(31, 'customer2@example.com', 101, 4, 1, '2024-10-28', 1, 'D7', 'Platinum', 350),
(32, 'customer1@example.com', 101, 1, 1, '2024-10-28', 1, 'A8', 'Gold', 500);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `cid` int(11) NOT NULL,
  `uname` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `gender` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`cid`, `uname`, `email`, `phone`, `gender`) VALUES
(1, 'Customer 3', 'customer3@example.com', '0300000001', 'Male'),
(2, 'Customer 2', 'customer2@example.com', '0300000002', 'female'),
(3, 'Customer 4', 'customer4@example.com', '0300000003', 'Female'),
(4, 'Customer 4', 'customer4@example.com', '0300000004', 'Female'),
(5, 'Customer 5', 'customer5@example.com', '0300000005', 'Male'),
(6, 'Customer 1', 'customer1@example.com', '0300000006', 'Male'),
(7, 'Customer 1', 'customer1@example.com', '0300000007', 'Female'),
(8, 'Customer 6', 'customer6@example.com', '0300000008', 'Male');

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
(1, 'Customer 1', 'Show times', 'customer1@example.com', '0300000001', 'When does the next show start?', '2024-10-07 04:01:02'),
(2, 'Customer 2', 'Show times', 'customer2@example.com', '0300000002', 'When does the next show start?', '2024-10-24 04:54:19'),
(4, 'Customer 3', 'Show times', 'customer3@example.com', '0300000003', 'When does the next show start?', '2024-10-28 11:56:00');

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
(101, 'Jurassic', '2019-10-16', 'J. A. Bayona', 'Chris Pratt', 'Bryce Dallas Howard', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/vn9mMeWcgoM\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/101.jpg', 'After a volcano eruption proves to be a threat for the dinosaurs', 'banners/101.jpg'),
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
(129, 'Supernatural\"', '2005-09-15', 'Robert Singer', 'Jared Padalecki ', 'Misha Collins joe', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/t-775JyzDTk?si=-ZagrTMJQ26r0CkP\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/129.jpg', 'When a woman mysteriously dies due to a supernatural event', 'banners/129.jpg'),
(130, 'Frozen', '2013-11-27', 'Chris Buck', 'Jennifer Lee', 'Kristen Bell, Idina Menzel', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/Zi4LMpSDccc?si=G0Ku4eR0NdiDtITp\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/130.jpg', 'When their kingdom is trapped in an eternal winter, two sisters must work together to find a way to end the snow and save their home.', 'banners/130.jpg'),
(131, 'Aladdin', '2019-05-24', 'Guy Ritchie', 'Mena Massoud', 'Naomi Scott liar', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/JcMtWwiyzpU?si=C4-klk0p1omE479M\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/131.jpg', 'A young man discovers a magical lamp that releases a genie, who helps him win the heart of a princess.', 'banners/131.jpg'),
(132, 'Matrix Resurrections', '2012-12-22', 'Lana Wachowski', 'Keanu Reeves', 'Carrie-Anne Moss', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/9ix7TUGVYIo?si=oN6ujnzyp1qfuLSF\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/132.jpg', 'Neo must confront the past and the choices he made in the Matrix.', 'banners/132.jpg'),
(133, 'Bad', '2022-01-17', 'Adil El Arbi, Bilall Fallah', 'Will Smith Moss', 'Martin Lawrence', '<iframe width=\"956\" height=\"538\" src=\"https://www.youtube.com/embed/hRFY_Fesa9Q?si=NV8UQrW6FEjY4el1\" frameborder=\"0\" allow=\"accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture\" allowfullscreen></iframe>', 'posters/133.jpg', 'The Bad Boys Mike and Marcus team up for one last ride.', 'banners/133.jpg');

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
(14, 'Visitor 1', 4, 'The movie was fantastic. Undoubtedly, it was up there with ARRIVAL in my books, showing a good sense of cinematography. Characters are introduced and taken from us in the sense of short stories, humans are not the protagonists for once, the Doors are and people need to figure out who reviews badly.\n\n\"Controversy\" on the \"Trans\" Character is absurd and portrays the realism that everyone is asking for, there is no way you can create a Sci-Fi film without having a sense of understanding between society.\n\nOverall the film was amazing and had some flaws, acting and other features. I did enjoy Jamal\'s point of view in the story where he communicates with one and then comes to terms with the existence after a mishap. 10/10 I would definitely love to see more Science Fiction like this.', 1729931266),
(15, 'Visitor 2', 3, 'This film had potential but was not done well. Very interesting and original plot but that\'s about the only good news. So many things do not make sense it is hard to watch. As soon as you start to get to know the characters it moves on to another scene with new characters and you never find out what happened to the others. (Side note: The characters consist of students, scientists, and random \"volunteers\" and not one person can speak without dropping the F bomb.)\n\n Also they say that roughly half the population has been gobbled up by these mysterious doors but the streets are always empty. Where are the other half? Seemingly in lock down but we don\'t even ever see any of the government or any newscasters, paramedics or military, etc. Although they do make a point to have the sound of jets randomly buzzing by every 5 minutes of the entire movie but even that is awkwardly done. \n\nThe one shining moment is when one scientist finds a way to communicate with the entity but, without warning or reason, we move on to a final scene that implies a strong, depressing prognosis and just like that, it\'s over.\n29 people found this helpful.\n', 1729931357),
(16, 'Visitor 3', 1, 'I love sci-fi movies. In fact, I even enjoy bad sci-fi movies if they’re weird enough. This one was bad, and weird, and yet it was one of the most boring movies I’ve watched. They constantly use a low, drawn-out drone sound in the background, as if something is going to happen or be revealed, but the only thing that ever gets revealed is how annoyingly thoughtless the characters and story are. The whole time, everyone is wondering “Whoaah, what are these doors?” without any form of critical thinking (apart from a brief moment at the end), and the whole setup of the plot is explained like 5 times to the audience. That just shows poor writing, that the writers couldn’t think of anything more interesting to tell the audience apart from the premise itself.', 1729931401),
(17, 'Visitor 4', 5, 'A sci-fi movie that crosses the bounderies of human understanding leaving you feeling open to new states of consciousness and beliefs. Very clever.  Probably not suited to those who haven\'t yet met with the awareness of universal love and acceptance of our phenomenal existence.  This film has introduced a concept so simple and yet too complicated for some to comprehend if you\'re own consciousness is still wrapped up in the mess that is our civilization.  Blew me away.  Simple folk keep away, you wont get it.', 1729931478),
(18, 'Visitor 5', 5, 'If you\'re a fan of The Twilight Zone then this will be right up your alley. So what that we\'re not told where the doors came from or what their purposes are - you\'re left to make your own assumptions and the ominous sounding \"Time to Refresh\" gives the movie a Matrix vibe but you decide...  I\'m glad I decided to watch despite the poor reviews.  If you\'re not a Sci-Fi fan then walk away - this movie doesn\'t deserve any more bad reviews.', 1729931515),
(20, 'Visitor 6', 2, 'aaaaaaaaaaaaaaaaaa', 1730141592);

-- --------------------------------------------------------

--
-- Table structure for table `shows`
--

CREATE TABLE `shows` (
  `id` int(11) NOT NULL,
  `showname` varchar(50) NOT NULL,
  `showtime` varchar(10) NOT NULL,
  `endtime` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shows`
--

INSERT INTO `shows` (`id`, `showname`, `showtime`, `endtime`) VALUES
(1, 'Morning Show', '11:00', '13:00'),
(2, 'Afternoon Show', '14:00', '16:00'),
(3, 'Evening Show', '17:00', '19:00'),
(4, 'Night Show', '20:00', '22:00');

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
(1, 'Dolmen Mall Cinema', 'Dolmen Mall Clifton', 123),
(2, 'Neuplex Cinema', 'Near Shaheed-e-Millat Expressway', 87),
(3, 'Atrium Cinema', ' Atrium Mall, 1, Tariq Road', 82),
(4, 'Capri Cinema', 'Near Ratan Talao', 90),
(5, 'Odeon Cinema', 'Near Gulshan-e-Iqbal', 70),
(6, 'The Forum Cinema', 'Forum Shopping Mall', 65);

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
('customer1@example.com', 'Customer 1', 'demo1234', 'customer'),
('admin', 'Administrator', 'demo1234', 'admin'),
('customer2@example.com', 'Customer 2', 'demo1234', 'customer'),
('customer3@example.com', 'Customer 3', 'demo1234', 'customer');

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
  ADD PRIMARY KEY (`cid`);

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
-- Indexes for table `review_table`
--
ALTER TABLE `review_table`
  ADD PRIMARY KEY (`review_id`);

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
  MODIFY `bid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `cid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `enquiry`
--
ALTER TABLE `enquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `review_table`
--
ALTER TABLE `review_table`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `shows`
--
ALTER TABLE `shows`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `theatre`
--
ALTER TABLE `theatre`
  MODIFY `tid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
