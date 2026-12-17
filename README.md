# Full-Stack C++ CGI & MySQL Movie Search Engine

A lightweight, server-side web application built with **C++17**, **MySQL**, and **Apache HTTP (`httpd`) CGI** on Fedora Linux. Users can search and filter a relational movie database by partial title, genre, and release year range through a clean HTML5/CSS3 web interface.




--- <img width="1920" height="1080" alt="Project_Showcase_1_GIF" src="https://github.com/user-attachments/assets/32028edf-27b0-4069-a79e-24442c44b142" />

## Architecture

```text
Browser (hw5.html + movie.css)
       │
       │  HTTP POST (URL-encoded form data)
       ▼
Apache HTTP Server (httpd + mod_cgi)
       │
       │  stdin
       ▼
C++17 CGI Binary (movies.cgi via mysql++)
       │
       │  SQL Query (localhost:3306)
       ▼
MySQL 8 Database (movies_db.Movies)
```

---

## Features

- **Multi-criteria filtering:** Search by partial title, genre, earliest release year, and latest release year—individually or combined.
- **Dynamic HTML rendering:** Parses URL-encoded HTTP `POST` streams from `stdin` and outputs styled HTML5 movie cards with direct IMDb links.
- **7-Column Relational Schema:** Normalized `Movies` table (`movieid`, `title`, `year`, `genres`, `imdbid`, `rating`, `raters`) seeded with 100 curated films.
- **Environment-based credentials:** Reads database credentials from environment variables (`DB_USER`, `DB_PASS`) rather than hardcoded secrets.

---

## Tech Stack

- **Backend:** C++17, `mysql++`, Apache Common Gateway Interface (CGI)
- **Database:** MySQL 8
- **Frontend:** HTML5, CSS3
- **Environment:** Fedora Linux, Apache (`httpd`), SELinux

---

## Project Structure

```text
movie-database-cgi/
├── homework5.cpp      # CGI entry point, POST parsing, SQL query builder
├── Movie.h            # Movie class declaration
├── Movie.cpp          # Movie class implementation & HTML rendering
├── hw5.html           # Search form & results iframe UI
├── movie.css          # Stylesheet for search results
├── sql/
│   └── seed.sql       # Schema creation & 100-movie seed dataset
└── docs/
    └── demo.png       # Application screenshot (optional)
```

---

## Local Setup (Fedora / RHEL Linux)

### 1. Database Setup

Create the database, application user, and load the seed data:

```bash
mysql -u root -p -e "
CREATE DATABASE IF NOT EXISTS movies_db;
CREATE USER 'movieuser'@'localhost' IDENTIFIED BY 'YOUR_PASSWORD';
GRANT ALL PRIVILEGES ON movies_db.* TO 'movieuser'@'localhost';
FLUSH PRIVILEGES;
"

mysql -u movieuser -pYOUR_PASSWORD movies_db < sql/seed.sql
```

### 2. Compile the C++ CGI Binary

Install the required development libraries (`mysql++-devel`, `mysql-devel`, `gcc-c++`), then compile directly into Apache's CGI directory:

```bash
g++ -std=c++17 homework5.cpp Movie.cpp -o /var/www/cgi-bin/movies.cgi \
    -I/usr/include/mysql++ -I/usr/include/mysql \
    -lmysqlpp -lmysqlclient

sudo chmod 755 /var/www/cgi-bin/movies.cgi
```

### 3. Deploy Frontend Files

```bash
sudo cp hw5.html movie.css /var/www/html/
sudo chmod 644 /var/www/html/hw5.html /var/www/html/movie.css
```

### 4. Configure SELinux & Start Apache

On Fedora/RHEL systems with SELinux enforcing, allow Apache CGI scripts to connect to MySQL and restore default file contexts:

```bash
sudo setsebool -P httpd_can_network_connect_db 1
sudo restorecon -Rv /var/www/html/ /var/www/cgi-bin/
sudo systemctl enable --now httpd
```

### 5. Run & Verify

Open `http://localhost/hw5.html` in your browser, or test the CGI binary directly from the terminal:

```bash
echo "title=Matrix&genre=&startYear=&endYear=" | /var/www/cgi-bin/movies.cgi
```

---

## Key Technical Challenges Solved

- **SELinux & Apache Permissions:** Diagnosed and resolved `403 Forbidden` static asset errors and blocked database sockets using `chmod`, `restorecon`, and the `httpd_can_network_connect_db` SELinux boolean.
- **Schema Synchronization:** Debugged `mysql++` row-indexing exceptions by aligning the 7-column relational schema across MySQL and the C++ `Movie` constructor.
- **Data Isolation:** Separated development credentials from version control using environment variables and `--no-tablespaces` database dumps.

---

## Author

**Michael Gamli**  
- GitHub: [@Blinking1st](https://github.com/Blinking1st)  
- LinkedIn: [linkedin.com/in/michael-gamli-903120303](https://www.linkedin.com/in/michael-gamli-903120303)
