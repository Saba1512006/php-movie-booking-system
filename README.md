# PHP Movie Booking System

A cinema booking website. Visitors browse films and watch trailers, customers pick a theatre, a show and their seats, and an admin panel manages everything behind it.

![Home page](docs/images/home.jpg)

| All movies | Booking a ticket |
|---|---|
| ![List of all movies](docs/images/movies.jpg) | ![Booking form on a movie page](docs/images/booking.jpg) |

![Admin dashboard](docs/images/admin.jpg)

## Features

**Visitors**
- Browse films with posters, cast and trailers
- Send an enquiry from the contact page
- Register and sign in

**Customers**
- Choose a date, theatre, show and seats
- Three seat categories: Gold (500), Platinum (350) and Side Box (200)
- See past bookings and cancel them

**Admin**
- Dashboard with the number of theatres, movies, customers and bookings
- Add, edit and delete movies, and add or delete theatres and shows
- See customers, bookings, users and enquiries

## Tech stack

PHP, MySQL, Bootstrap and jQuery

## Database

```mermaid
erDiagram
    customers ||--o{ booking : makes
    movie ||--o{ booking : "is booked in"
    theatre ||--o{ booking : hosts
    shows ||--o{ booking : "takes place at"
    booking {
        int bid PK
        varchar cid "email of the customer"
        int mid
        int tid
        int sid
        date bdate
        varchar seatnums
        varchar Category
        int amount
    }
    movie {
        int mid PK
        varchar mname
        date reldate
        varchar director
        varchar trailer
        varchar poster
    }
    theatre {
        int tid PK
        varchar tname
        varchar location
        int seats
    }
    shows {
        int id PK
        varchar showname
        varchar showtime
        varchar endtime
    }
    customers {
        int cid PK
        varchar uname
        varchar email
    }
```

The tables `users`, `enquiry` and `review_table` stand on their own. The links above are made in the PHP code, the database has no foreign keys.

## Folders

| Path | What is in it |
|---|---|
| `Source Code/moviedb.sql` | Tables and sample data |
| `Source Code/TicketBooking/` | The website, one PHP file for each page or action |
| `Source Code/TicketBooking/dbcon.php` | Database connection |
| `Source Code/TicketBooking/dbfun.php` | Shared database functions |
| `Source Code/TicketBooking/posters`, `banners` | Pictures of the films |

## Getting started

You need PHP and MySQL, for example from [XAMPP](https://www.apachefriends.org/).

1. Create a database named `moviedb` and import `Source Code/moviedb.sql`.
2. If your MySQL user is not `root` without a password, change `Source Code/TicketBooking/dbcon.php`.
3. Copy `Source Code/TicketBooking` into `htdocs`, start Apache and MySQL, and open `http://localhost/TicketBooking/`.

### Demo accounts

| Role | User | Password |
|---|---|---|
| Admin | `admin` | `demo1234` |
| Customer | `customer1@example.com` | `demo1234` |

Every person in the sample data is invented.

## Known limits

This is a study project for a local server. Passwords are stored as plain text and the SQL is built from form input, so it needs password hashing and prepared statements before it goes on a public server.
