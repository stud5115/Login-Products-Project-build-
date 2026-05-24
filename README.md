# PHP Remedies — Product Order & Admin System

A full-stack web application built with PHP and MySQL that demonstrates a complete product ordering system with an admin portal. Built as part of a PHP and database module to understand how server-side scripting, databases, and access control work together.

---

## What it does

**Customer side:**
- Browse products loaded dynamically from a MySQL database
- Select quantities and submit an order
- Receive a generated receipt with itemised costs and total

**Admin side:**
- Secure login with cookie-based session management
- Role-based access control (permission levels)
- Add new products directly to the database

---

## Tech stack

| Tool | Purpose |
|---|---|
| PHP | Server-side scripting and business logic |
| MySQL | Relational database for products, orders, and users |
| HTML5 / CSS3 | Frontend structure and styling |
| MAMP / XAMPP | Local development environment |

---

## Project structure

```
/
├── index.php           # Product listing and order form (customer view)
├── getOrder.php        # Processes order and displays receipt
├── dbconn.php          # Database connection
├── web.css             # Styling
├── remedies.sql        # Database schema and seed data
└── admin/
    ├── index.html      # Admin login page
    ├── login.php       # Login processing and cookie setup
    ├── addProd.php     # Add product form (restricted)
    └── insertProd.php  # Inserts new product into database
```

---

## How to run locally

1. Install [MAMP](https://www.mamp.info/) or [XAMPP](https://www.apachefriends.org/)
2. Clone this repo into your `htdocs` folder
```bash
git clone https://github.com/Njabulo-Kubheka/Login-Products-Project-build-.git
```
3. Import `remedies.sql` into MySQL via phpMyAdmin
4. Update `dbconn.php` with your local database credentials
5. Start Apache and MySQL in MAMP/XAMPP
6. Open `http://localhost/Login-Products-Project-build-/` in your browser

---

## Key concepts demonstrated

- PHP `$_POST` form handling and input processing
- MySQL database connectivity and querying (`SELECT`, `INSERT`)
- Dynamic HTML generation from database results using PHP loops
- Cookie-based authentication and session management
- Role-based access control using permission levels
- SQL injection awareness and basic security considerations
- Full separation of customer-facing and admin-facing functionality

---

## Skills demonstrated

- Full-stack PHP + MySQL web development
- Relational database design and SQL query writing
- Server-side form processing and data validation
- Access control and authentication logic
- Building dynamic, database-driven web pages

---

## Author

**Njabulo Kubheka**
BCom Information Systems — University of the Western Cape
[LinkedIn](https://www.linkedin.com/in/njabulo-kubheka) | [GitHub](https://github.com/Njabulo-Kubheka)
