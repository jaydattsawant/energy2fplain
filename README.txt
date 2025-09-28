
Energy Club Website (PHP + MySQL) - Prototype (Plain-text passwords)

Quick Setup (3 steps)
1) Copy the folder to your web server document root (e.g., C:\xampp\htdocs\ or /var/www/html/)
2) Import the database:
   - In phpMyAdmin: Select Import -> choose db.sql
   - Or from terminal: mysql -u root -p < db.sql
   This creates the 'energyclub' database and sample data.
3) Open the site in browser: http://localhost/energyclub_website_plain/index.php

Test Logins:
- Backup (4): aliceb / backup123, bobb / backup123, carolb / backup123, daveb / backup123
- Council (10): evec / council123, frankc / council123, council1..council8 (password: council123)
- Club (10): ginac / club123, hankc / club123, ivyc / club123, jackc / club123, karac / club123, club1..club5 (password: club123)

Notes:
- Passwords are stored in plain text by your request. This is insecure for production.
- Council members can edit Home/About/Join pages from their dashboard.
- Backup members can add/remove Council members from their dashboard.
- For file uploads or production hardening, add validations and use secure password storage.
