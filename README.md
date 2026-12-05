# TripLink — Travel Booking Web App

TripLink is a multi-page travel booking website built with **PHP** and **MySQL**. Users can sign up, log in, add flights and hotels, and browse what has been added. It also includes About and Contact pages.

## Features

- **Accounts:** sign-up and login with hashed passwords (`password_hash` / `password_verify`) and PHP sessions
- **Flights:** add flights (number, route, dates, airline, price) and list them
- **Hotels:** add hotel stays (city, hotel, check-in/out, price per night, rating) and list them
- **Pages:** home menu, views (listings), about us, contact form

## Tech stack

PHP · MySQL (mysqli) · HTML · CSS · JavaScript

## Project structure

| File | Purpose |
|---|---|
| `connection.php` | Database connection, configured with environment variables |
| `schema.sql` | Creates the database and the `users`, `flights` and `hotels` tables |
| `signup.php` / `login.php` / `logout.php` | Authentication and session handling |
| `menu.php` | Home page after login |
| `flight_form.php` / `hotel_form.php` | Forms that insert flights and hotels |
| `views.php` | Lists stored flights and hotels |
| `aboutus.php` / `contact_us.php` | Static pages |

## Run locally (XAMPP / WAMP)

1. Copy the project into your web root (e.g. `htdocs/TripLink`).
2. Start Apache and MySQL, then create the database:
   ```bash
   mysql -u root -p < schema.sql
   ```
3. Open `http://localhost/TripLink/signup.php`.

### Configuration

The defaults work with a standard local XAMPP install. To use other settings, set these environment variables:

| Variable | Default | Meaning |
|---|---|---|
| `DB_HOST` | `localhost` | MySQL host |
| `DB_USER` | `root` | MySQL user |
| `DB_PASS` | *(empty)* | MySQL password |
| `DB_NAME` | `booking_app_db` | Database name |
| `APP_DEBUG` | *(off)* | Set to `1` to show PHP errors while developing |

## Security notes

- Passwords are stored only as `password_hash()` hashes.
- All database writes and the login lookup use **prepared statements**, so user input cannot alter SQL queries.
- Output in listings is escaped with `htmlspecialchars()` to prevent XSS.
- The session ID is regenerated after login to prevent session fixation.
- PHP and database errors are logged, not shown to users, unless `APP_DEBUG=1`.

## Limitations and next steps

- The add-flight/hotel pages do not yet require login, and forms have no CSRF tokens
- No booking flow linking users to flights or hotels yet
- No automated tests
