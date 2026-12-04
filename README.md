# PG Accommodation Manager

A full-stack Paying Guest (PG) management web application built with **HTML, CSS, JavaScript, Java (built-in HttpServer), JDBC, and MySQL**.

## Features

- **PG Rooms (`pg_rooms`)**: Add and delete rooms (`Single`, `Double`, `Triple`), set bed capacity and monthly rent, and track live bed occupancy and room status (`Available`, `Full`, `Maintenance`).
- **Boarders (`boarders`)**: Transactional check-in and check-out that automatically updates room bed counts, plus deletion of checked-out resident history.
- **Rent Dues (`rent_dues`)**: One-click monthly due generation for all active boarders, partial/full payment recording via modal, and automatic `Pending` / `Partial` / `Paid` status tracking.
- **Dashboard Summary**: Real-time KPI cards for total rooms, occupied beds, active boarders, and outstanding rent.

## Tech Stack

- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Backend**: Java (`com.sun.net.httpserver.HttpServer`), JDBC
- **Database**: MySQL (`pg_manager`)

## Project Structure

```text
pg-accommodation-manager/
├── lib/                        # MySQL Connector/J JDBC driver (.jar)
├── public/                     # Frontend assets (index.html, styles.css, app.js)
├── sql/
│   └── schema.sql              # MySQL database and table definitions
├── src/
│   ├── DBConnection.java       # JDBC connection loader (reads db.properties)
│   └── PgServer.java           # HTTP API and static file server
├── db.properties.example       # Sample MySQL configuration template
├── run.bat                     # Windows compile & start helper script
└── .gitignore
```

## Setup & Run (Windows)

1. **Create the MySQL Database**
   - Open MySQL Workbench and execute `sql/schema.sql`.
   - This creates the `pg_manager` database with `pg_rooms`, `boarders`, and `rent_dues` tables.

2. **Configure Database Credentials**
   - Copy `db.properties.example` to `db.properties`.
   - Update `db.user` and `db.password` in `db.properties` with your MySQL credentials.

3. **Add the MySQL JDBC Driver**
   - Place `mysql-connector-j-9.x.x.jar` inside the `lib/` folder.

4. **Compile & Run**
   - Double-click `run.bat`, **or** run in PowerShell:
     ```powershell
     mkdir out -Force
     javac -d out src\DBConnection.java src\PgServer.java
     java -cp "out;lib\mysql-connector-j-9.5.0.jar" PgServer
     ```
   - Open `http://localhost:8080` in your browser.
