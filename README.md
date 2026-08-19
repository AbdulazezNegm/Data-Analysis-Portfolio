# Smart POS & ERP System 
#### Video Demo:  <[URL HERE]>
#### Description:

The Smart POS & ERP System is a comprehensive, offline-first Enterprise Resource Planning and Point of Sale application designed to manage inventory, sales, contacts, and cash flow seamlessly. Built primarily for desktop environments, it bridges the gap between modern web technologies and stable offline operations, ensuring that businesses can operate continuously without relying on active internet connections.

This project was developed as the final project for CS50x. It utilizes a robust Model-View-Controller (MVC) architecture, heavily relying on Python and Flask for the backend, SQLite for data persistence, and Bootstrap combined with vanilla JavaScript (AJAX) for a responsive, asynchronous frontend.

---

### 🏗️ Architecture & Design Decisions

Throughout the development lifecycle, several critical engineering decisions were made to prioritize security, performance, and user experience:

**1. Offline-First Desktop Integration (`pywebview`)**
While web applications are standard, many local businesses suffer from unstable internet. Instead of deploying to a cloud server, this system is designed to run locally. I utilized `pywebview` in `main.py` to wrap the Flask server in a native desktop GUI. This provides the user with a standalone software experience while maintaining the flexibility of web technologies under the hood.

**2. Database Self-Healing & Data Integrity**
The database (`database.db`) uses SQLite for lightweight, file-based storage. To ensure data persistence and prevent corruption:
*   **Self-Healing Protocol:** The system automatically checks for the database file on startup. If missing, it attempts to restore from the latest local backup or initializes a fresh schema with a default Admin account.
*   **Soft Deletion:** Instead of hard-deleting records (which breaks foreign key constraints in financial logs), I implemented an `is_deleted` flag across core tables (Users, Products, Categories). This preserves historical financial integrity.
*   **Foreign Keys Enforced:** SQLite disables foreign keys by default. I explicitly enabled `PRAGMA foreign_keys = ON;` in the connection pipeline to enforce relational rules between invoices, stock movements, and contacts.

**3. Strict Security Measures**
*   **Session Fixation Prevention:** During authentication, the system completely clears the old session (`session.clear()`) before generating a new authenticated session, thwarting session hijacking attacks while preserving the user's UI language preference.
*   **SQL Injection Prevention:** All database interactions strictly utilize parameterized queries (`?`) rather than string formatting.
*   **Password Cryptography:** User passwords are encrypted using `generate_password_hash` (PBKDF2 with SHA-256) via the `werkzeug.security` library.

**4. UI/UX and RTL Responsiveness**
The frontend is bilingual (English and Arabic). Designing a Point of Sale interface requires a zero-friction user experience.
*   **AJAX POS Cart:** The POS screen processes barcode scans, quantity updates, and checkout procedures asynchronously using JavaScript. This prevents page reloads, ensuring the cashier's workflow remains uninterrupted.
*   **Bootstrap Flex Order:** To accommodate Right-to-Left (RTL) Arabic UI alongside LTR English on mobile devices, I manipulated Bootstrap's grid system using `order-lg-first` and `order-last`. This ensures the POS checkout cart remains at the top of the screen on mobile devices while resting properly on the side during desktop usage.

---

### 📂 File Structure & Modularity

To avoid "spaghetti code" and ensure scalability, the application is modularized using Flask Blueprints:

*   **`main.py`**: The entry point. Toggles between development mode and production offline desktop mode (spawning a daemonized Flask thread and launching the GUI).
*   **`backup_manager.py`**: Automates the backup process, zipping the SQLite database and generating CSV reports for the business owner upon application exit.
*   **`app/`**: The core application directory containing the MVC logic.
    *   **`__init__.py`**: The Application Factory. Registers blueprints, initializes the database, and injects global translation contexts.
    *   **`database.py`**: Contains the DDL (Data Definition Language) schema and connection logic.
    *   **`translations.py`**: A custom, lightweight translation engine mapping text keys to English/Arabic strings.
    *   **`utils/decorators.py`**: Contains custom decorators (`@login_required`, `@admin_required`) for Role-Based Access Control (RBAC).
    *   **`routes/`**: Contains modular logic files (`auth.py`, `inventory.py`, `pos.py`, `contacts.py`, `cash_flow.py`).
    *   **`templates/`**: Jinja2 HTML templates, utilizing layout inheritance (`base.html`).

---

### 🚀 How to Run (Evaluator Instructions)

1. Ensure Python 3.x is installed.
2. Install dependencies: `pip install -r requirements.txt`
3. Run the application: `python main.py`
4. **Login Credentials:** 
   * Username: `admin`
   * Password: `admin123`

*Note: The system supports dynamic language switching (AR/EN). You can change the language from the top navbar.*
*Acknowledgments: AI assistants (LLMs) were used during the development of this project strictly for debugging, code refactoring, and exploring architectural best practices, in accordance with CS50's academic honesty policy for the final project.*
