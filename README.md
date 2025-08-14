# Mutli-stage builds and Docker Compose with To-Do Node.js App and MySQL

This project demonstrates Docker multi-stage builds by containerizing a To-Do Node.js application. The application and MySQL database are orchestrated using Docker Compose.

Features:

- Multi-stage Dockerfile for optimized image size
- Node.js backend with MySQL database integration
- Web interface (HTML, CSS, JavaScript)
- Docker health checks for reliable startup
- Volume for database data persistence 

---

## Project Overview

The aim of the project included:

1. **Creating a Dockerfile** using a multi-stage build to containerize the application.
2. **Using Docker Compose** to automate spinning up application and database containers, and manage service dependencies.

### Architectural Diagram

![](images/image.png)

---

## Project Structure

```
project-root/
│
├── Dockerfile               # Multi-stage build for Node.js app
├── docker-compose/             
│   ├── docker-compose.yml   # Compose file to define app & db services
├── package.json             # App dependencies
├── yarn.lock
├── src/                     # App source code
│   ├── index.js
│   ├── persistence/
│   ├── routes/
│   ├── static/
│   │   ├── index.html
│   │   ├── styles.css
│   │   └── script.js
│   └── ...
└── README.md                # Project documentation
```

---

## Steps to Run

1. **Clone the project repository**

   ```bash
   git clone https://github.com/ntando-mv15/node-mysql-multistage-docker.git
   cd docker-compose
   ```

2. **Run with Docker Compose**

   ```bash
   docker compose up
   ```

   This will:

   * Build and run the Node.js app container.
   * Start the MySQL container.
   * Ensure the app only starts after MySQL is ready (via healthcheck).

---

## Key Learnings

1. Multi-stage builds help create **smaller, production-ready images** by separating build and runtime stages.
2. `yarn install` installs all dependencies, including both devDependencies and production dependencies, thus making the image file bulky. To keep the image lightweight, best practice is to use `yarn install --production` in the final stage to install dependencies needed in production only. 
3. The `depends_on` in Docker Compose only controls container start order; a **healthcheck** ensures the database is ready before the app connects.

## Project Documentation

To see decision-making steps and troubleshooting details, please find the **full project documentation** here.

---










