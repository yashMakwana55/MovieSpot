# MovieSpot

![MovieSpot Logo](https://via.placeholder.com/150x50?text=MovieSpot) <!-- You can replace this with your actual logo -->

MovieSpot is a comprehensive, dual-application movie ticket booking system. It is designed to provide a seamless movie-going experience for users while offering robust management capabilities for theater administrators. The project consists of two separate but integrated applications: **UserSide** and **AdminSide**.

---

## 🎯 Key Features

### 👤 User Application (`UserSide`)
The user-facing portal allows customers to browse movies, book tickets, and manage their reservations.

* **User Authentication:** Secure registration and login system.
* **Movie Discovery:** Browse dynamic catalogs of currently showing and upcoming movies.
* **Trailers:** Integrated movie trailer viewing experience.
* **Seat Selection:** Interactive seat layout for choosing preferred seats during the booking process.
* **Payment Processing:** Integrated flow for ticket purchasing.
* **User Dashboard:** A personalized "My Bookings" section to view booking history.
* **Digital Tickets:** Ability to download generated PDF tickets for offline use.

### 🛡️ Admin Application (`AdminSide`)
The administrative dashboard designed for theater staff to manage operations, movies, and view metrics.

* **Dynamic Dashboard:** Real-time statistics displaying counts for movies, theaters, showtimes, and recent bookings.
* **Movie Management:** Add, update, and remove movies from the platform.
* **Showtime Configuration:** Schedule showtimes across different theaters and screens.
* **Pricing Management:** Dynamic control over ticket prices based on showtimes and seating categories (e.g., VIP, Standard).
* **Booking Management:** Comprehensive view of all user bookings to monitor activity and resolve issues.

---

## 🛠️ Technologies Used

* **Language:** Java (Java EE)
* **Web Technologies:** Servlets, JSP (JavaServer Pages), HTML5, CSS3, JavaScript
* **Database:** MySQL (via JDBC)
* **Build Tool:** Ant
* **IDE Compatibility:** NetBeans, Visual Studio Code
* **Architecture:** MVC (Model-View-Controller) pattern

---

## 📁 Project Structure

The repository is split into two primary Java Web Projects:

```text
MovieSpot/
│
├── AdminSide/        # Administrative web application
│   ├── src/          # Java source files (Controllers, Models, DB Utils)
│   ├── web/          # JSP, CSS, JS, and image assets
│   └── build.xml     # Ant build configuration
│
├── UserSide/         # Customer-facing web application
│   ├── src/          # Java source files (Controllers, Models, DB Utils)
│   ├── web/          # JSP, CSS, JS, and image assets
│   └── build.xml     # Ant build configuration
│
└── uploads/          # Directory for storing uploaded media (posters, etc.)
```

---

## 🚀 Setup and Installation

### Prerequisites
* **Java Development Kit (JDK):** Version 8 or higher
* **Application Server:** Apache Tomcat (v8.5 or higher recommended)
* **Database:** MySQL Server
* **IDE (Optional but recommended):** NetBeans IDE or IntelliJ IDEA / Eclipse / VS Code with Java extensions

### Installation Steps

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/MovieSpot.git
   cd MovieSpot
   ```

2. **Database Setup:**
   * Ensure your MySQL server is running.
   * Create a database named `moviespot` (or as configured in your DB connection class).
   * Execute the provided SQL scripts (if any) or use the utility classes like `PopulateDB.java` found in the project to seed the database schemas and initial data.

3. **Configure Database Credentials:**
   * Navigate to the Database Utility classes (e.g., `DBConnection.java` or similar) in both `UserSide/src/java/...` and `AdminSide/src/java/...`.
   * Update the JDBC URL, username, and password to match your local MySQL configuration.

4. **Build and Deploy:**
   * **Using NetBeans:** 
     * Open both `UserSide` and `AdminSide` as separate projects.
     * Right-click the project -> Resolve Missing Server (if prompted) -> Select your Tomcat instance.
     * Right-click -> Clean and Build.
     * Right-click -> Run (this will deploy it to Tomcat and open it in your browser).
   * **Using Ant (Command Line):**
     * Navigate into `UserSide` and run `ant dist` to create a `.war` file, then deploy it to your Tomcat `webapps` directory. Repeat for `AdminSide`.

5. **Access the Applications:**
   * **User Portal:** `http://localhost:8080/UserSide` (port may vary based on your Tomcat setup)
   * **Admin Portal:** `http://localhost:8080/AdminSide`

---

## 🤝 Contributing

Contributions are welcome! If you have suggestions for improvements or find any bugs, please feel free to:
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.
