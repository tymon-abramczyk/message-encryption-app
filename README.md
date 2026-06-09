# Message Encryption App

Full-stack web application for secure message encryption/decryption with user authentication, built with React, Spring Boot, and PostgreSQL. Features include input validation, SQL injection prevention, XSS protection, and responsive design.

## Prerequisites

Ensure you have the following installed on your system:

- **Docker & Docker Compose** ([Install](https://docs.docker.com/get-docker/))
- **Java 21+** (JDK) ([Install](https://www.oracle.com/java/technologies/downloads/))

## Quick Start

### 1. Start PostgreSQL Database

```bash
# From project root, start PostgreSQL container in the background
# Make sure the Docker Engine is running before you run this command
docker-compose up -d
```

### 2. Start Backend Server

```bash
# Navigate to backend directory
cd backend

# Run Spring Boot application
./mvnw spring-boot:run
```

### 3. Access the Application

- **Backend API:** http://localhost:8080
- **Swagger API Documentation:** http://localhost:8080/swagger-ui.html
- **PostgreSQL Database:**
  - Host: `localhost`
  - Port: `5432`
  - Database: `message_encryption`
  - User: `postgres`
  - Password: `postgres`
