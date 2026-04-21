# Todo Webapp 📝

A full-stack Todo web application built with Flask, PostgreSQL, and a clean HTML/CSS/JS frontend. Fully containerized with Docker Compose.

## 📁 Project Structure

```
todo-webapp/
├── templates/
│   └── index.html         # Frontend UI (HTML + CSS + JS)
├── app.py                 # Flask backend & database models
├── requirements.txt       # Python dependencies
├── Dockerfile             # Docker image for Flask app
├── docker-compose.yml     # Orchestrates Flask + PostgreSQL
├── .gitignore             # Files excluded from Git
└── README.md              # Project documentation
```

## ✨ Features

- ✅ Create tasks
- 📋 View all tasks
- ✏️  Edit tasks inline
- ☑️  Mark tasks as complete / incomplete
- 🗑️  Delete individual tasks
- 🧹 Clear all completed tasks
- 🔍 Filter by All / Active / Completed
- 💾 Persistent storage with PostgreSQL
- 🐳 Fully containerized with Docker Compose

## 🚀 Getting Started

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/)
- [Git](https://git-scm.com/)

### Run with Docker Compose

```bash
# Start the app (Flask + PostgreSQL)
docker compose up --build

# Run in background
docker compose up --build -d

# Stop everything
docker compose down

# Stop and wipe the database
docker compose down -v
```

Visit: **http://localhost:5000**

### Run Locally (without Docker)

```bash
pip install -r requirements.txt
export DATABASE_URL=postgresql://postgres:postgres@localhost:5432/tododb
python app.py
```

## 🛣️ API Endpoints

| Method | Endpoint        | Description       |
|--------|-----------------|-------------------|
| GET    | `/`             | Serve frontend UI |
| GET    | `/todos`        | List all todos    |
| POST   | `/todos`        | Create a todo     |
| PUT    | `/todos/<id>`   | Update a todo     |
| DELETE | `/todos/<id>`   | Delete a todo     |

## 🛠️ Built With

- [Python 3.11](https://www.python.org/)
- [Flask 3.0](https://flask.palletsprojects.com/)
- [Flask-SQLAlchemy](https://flask-sqlalchemy.palletsprojects.com/)
- [PostgreSQL 16](https://www.postgresql.org/)
- [Docker](https://www.docker.com/) & [Docker Compose](https://docs.docker.com/compose/)

## 📄 License

This project is open source and available under the [MIT License](LICENSE).