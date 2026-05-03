PHP Remedies Web Application
This project is a simple PHP web application that demonstrates:

* A product ordering system (customer side)
* An admin system with login and access control
* Database integration for retrieving and inserting data

The application shows how user input is processed, stored, and displayed using server-side scripting.

Key Concepts Demonstrated:
* PHP server-side scripting
* Form handling using `$_POST`
* Database connectivity using MySQL
* SQL queries (`SELECT`, `INSERT`)
* Dynamic HTML generation using PHP
* Arrays and loops (`foreach`)
* Cookies for login and access control
* Basic security considerations (e.g. SQL injection awareness)
 
🗂️ Project Structure
```
/incl
    dbconn.php        # Database connection file

/css
    web.css           # Styling

/index.php            # Product listing and order form
/getOrder.php         # Processes order and displays summary

/admin/
    index.html        # Login page
    login.php         # Login processing
    addProd.php       # Add product form (restricted access)
    insertProd.php    # Inserts new product into DB
```

How the Application Works

## Customer Order Flow

1. Products are loaded from the database and displayed.
2. User selects quantities using dropdown menus.
3. Form is submitted using `POST`.
4. PHP processes the data:

   * Filters out items with quantity = 0
   * Stores valid items in an array
   * Builds a dynamic SQL query
5. Database returns product details.
6. PHP calculates total cost and displays a receipt.

## Admin Flow

1. User logs in via login form.
2. PHP checks credentials against database.
3. If valid:

   * Cookies are set (`logged`, `level`)
4. Access is granted based on user level.
5. Admin can add new products.
6. Product data is inserted into the database.

---

##  Access Control

Access to admin pages is restricted using cookies:

* `logged` → indicates if user is logged in
* `level` → determines permission level

Example:

```php
if ($_COOKIE['logged'] && $_COOKIE['level'] <= 3)
```

---

## Requirements

* PHP (via MAMP/XAMPP)
* MySQL database
* Web browser

---

## 🚀 How to Run

1. Place project in your `htdocs` folder (MAMP/XAMPP).
2. Import the database into MySQL.
3. Update `dbconn.php` with your database credentials.
4. Start Apache and MySQL.
5. Open in browser:

   ```
   http://localhost/your-folder-name/
   ```

---

## 📚 Learning Purpose

This project was developed as part of coursework to understand:

* How PHP interacts with databases
* How to process user input
* How to build dynamic web applications

---

## Author

Student project for PHP & MySQL module.
