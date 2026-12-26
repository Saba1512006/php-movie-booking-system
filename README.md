# PHP Movie Booking System

A cinema ticket booking web application — browse movies, view trailers, select theatres/showtimes, and book tickets.

![Movie Booking System](docs/images/cover.jpg)

## Features

- Movie catalog with banners and trailers
- Theatre and showtime selection
- Ticket booking flow
- Admin movie management (add/update)
- User accounts

## Tech stack

PHP · MySQL

## Local setup

1. Import `Source Code/moviedb.sql` into a MySQL database named `moviedb`.
2. Update credentials in `Source Code/TicketBooking/dbcon.php` if your local MySQL setup differs from the defaults (`root` / no password).
3. Point your web server's document root at `Source Code/TicketBooking/`.

Demo accounts in the database (all people in it are invented):

| Role | User | Password |
|---|---|---|
| Admin | `admin` | `demo1234` |
| Customer | `customer1@example.com` | `demo1234` |

This is a study project for a local server. It stores passwords as plain text and builds SQL from form input, so do not put it on a public server as it is.

## More

The project with pictures: [sabasolves.com/projects/movie-booking-system](https://sabasolves.com/projects/movie-booking-system/)  
Other work and contact: [sabasolves.com](https://sabasolves.com)
