# Namude Kadda – Local E-Commerce Platform

**Nammude Kadda. Nammude Shopping.**

Namude Kadda is a local-shopping marketplace prototype that connects shoppers with products and nearby stores. The project includes a web frontend, a Flask API backed by MySQL, shopping-cart and order endpoints, user registration and login, and a product-recommendation endpoint.

---

## Project Features

- **Product browsing:** Loads product listings from the MySQL-backed API.
- **Search and categories:** Searches products and filters by category.
- **Local stores:** Displays local seller/store information.
- **Shopping cart:** Supports cart retrieval, adding items, and removing items.
- **User accounts:** Provides registration and login API endpoints.
- **Order flow:** Includes order creation and order-history endpoints.
- **Kadda AI:** Provides product recommendations from a user's shopping request using the backend's current matching logic.
- **Responsive interface:** Marketplace layout with navigation, product cards, cart, and account modals.

This is a project prototype. The demo data, API behaviour, database setup, and local environment determine which features are available when running it.

## Technology Stack

| Area | Technology |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Backend (primary documented setup) | Python, Flask, Flask-CORS |
| Database | MySQL |
| Python database driver | mysql-connector-python |
| Environment configuration | python-dotenv |
| Alternate backend scaffold | Node.js, Express, mysql2, bcryptjs |

## Repository Structure

The project files are grouped by responsibility. The frontend remains in its own folder and the Flask API runs from the backend folder.

```text
NAMMUDE_KADA/
│
├── frontend/
│   ├── index.html
│   ├── style.css
│   └── script.js
│
├── backend/
│   ├── app.py
│   ├── schema.sql
│   ├── requirements.txt
│   ├── .env.example
│   ├── db.js
│   ├── server.js
│   ├── package.json
│   └── package-lock.json
│
├── scripts/
│   ├── start.bat
│   └── start-python.bat
│
├── .gitignore
└── README.md
```

> The Flask backend is the primary documented run path. The Express server file currently references route modules under `backend/routes/` that are not included in this repository snapshot, so the Node.js option is not yet complete.

## Getting Started

### 1. Requirements

Install the following before running the project:

- Python 3.10 or later
- MySQL Server
- Node.js only if you plan to work on the alternate Express backend

### 2. Clone the repository

```bash
git clone https://github.com/athulkkoshy/NAMMUDE_KADA.git
cd NAMMUDE_KADA
```

### 3. Create the backend environment file

Copy the example file:

**Windows PowerShell**
```powershell
Copy-Item backend/.env.example backend/.env
```

**macOS / Linux**
```bash
cp backend/.env.example backend/.env
```

Open `backend/.env` and set your local MySQL credentials. Do not commit this file.

### 4. Create the database and tables

Make sure the MySQL service is running, then run the SQL schema from the repository root:

```bash
mysql -u root -p < backend/schema.sql
```

Enter your MySQL password when prompted. The database name is `namude_kadda`.

### 5. Install Python dependencies

```bash
python -m venv .venv
```

Activate the virtual environment:

**Windows PowerShell**
```powershell
.venv\Scripts\Activate.ps1
```

**macOS / Linux**
```bash
source .venv/bin/activate
```

Install the backend packages:

```bash
pip install -r backend/requirements.txt
```

### 6. Start the Flask backend

```bash
cd backend
python app.py
```

The backend runs on:

- Frontend: [http://localhost:5000/frontend/](http://localhost:5000/frontend/)
- API health/root: [http://localhost:5000/](http://localhost:5000/)
- Products API: [http://localhost:5000/api/products](http://localhost:5000/api/products)
- Stores API: [http://localhost:5000/api/stores](http://localhost:5000/api/stores)

The Flask app serves the files from the `frontend/` folder, so use the frontend URL above to keep API calls on the same origin.

### Windows launcher

You can also run `scripts/start-python.bat` from File Explorer after completing the database and Python dependency setup.

## Database

The schema file `backend/schema.sql` creates the `namude_kadda` database and its marketplace tables, including product, store, user, cart, and order data.

## Environment Variables

Set these values in your local `backend/.env` file:

| Variable | Purpose | Example |
|---|---|---|
| `PORT` | Flask server port | `5000` |
| `DB_HOST` | MySQL host | `localhost` |
| `DB_PORT` | MySQL port | `3306` |
| `DB_USER` | MySQL username | `root` |
| `DB_PASSWORD` | MySQL password | Your local password |
| `DB_NAME` | Database name | `namude_kadda` |

Never put real credentials in source code or commit your `.env` file.

## Notes and Limitations

- A running MySQL server and an imported schema are required for database-backed features.
- The current Express backend is an incomplete alternative: its referenced `routes/` modules are absent. Use the Flask backend for the documented local run path.
- The repository's demo credentials and sample content should be treated as development-only, not production authentication.
- A production deployment would need HTTPS, secure session/token handling, input validation, rate limiting, payment integration, and a managed database configuration.

## Future Improvements

- Complete and test the Express route/controller modules.
- Add seller registration and store-management tools.
- Add secure session management and role-based access.
- Integrate a production payment gateway.
- Add delivery tracking and order notifications.
- Improve recommendation quality and explainability.
- Deploy the frontend and API with production environment configuration.

## Developer

**Athul K Koshy**  
BCA – Artificial Intelligence & Machine Learning

- **GitHub:** [@athulkkoshy](https://github.com/athulkkoshy)
- **LinkedIn:** [Connect with me](https://www.linkedin.com/in/athul-k-koshy-340bb8325/)
- **Portfolio:** [Visit my portfolio](https://athulkkoshy1.netlify.app/)

---

*Built as a full-stack local e-commerce project.*
