# Blog Platform Backend

Backend service for a modern blogging platform built with Spring Boot, PostgreSQL, and JWT Authentication.

## Features

- JWT Authentication
- Blog Post Management
- Draft & Publish Workflow
- Categories Management
- Tags Management
- RESTful API Design
- Global Exception Handling
- PostgreSQL Persistence
- Docker Support

---

## Tech Stack

| Technology | Version |
|------------|----------|
| Java | 21 |
| Spring Boot | 3.4 |
| Spring Security | Latest |
| Spring Data JPA | Latest |
| PostgreSQL | 16 |
| MapStruct | 1.6.3 |
| Lombok | 1.18.36 |
| JWT (jjwt) | 0.11.5 |
| Docker | Latest |

---

## Architecture

```text
Controller
    ↓
Service
    ↓
Repository
    ↓
PostgreSQL
```

Authentication Flow

```text
Client
  ↓
JWT Token
  ↓
JwtAuthenticationFilter
  ↓
Spring Security
  ↓
Protected Resources
```

---

## Project Structure

```text
src/main/java/com/devtiro/blog

├── controllers
│   ├── AuthController
│   ├── PostController
│   ├── CategoryController
│   └── TagController
│
├── services
│   ├── interfaces
│   └── impl
│
├── repositories
│
├── domain
│   ├── entities
│   └── dtos
│
├── mappers
│
├── security
│
└── config
```

---

## Domain Model

### User

- id (UUID)
- email
- password
- name

### Post

- id
- title
- content
- status
- readingTime
- author
- category
- tags

### Category

- id
- name

### Tag

- id
- name

---

## Running Locally

### Clone Repository

```bash
git clone https://github.com/yourusername/blog-backend.git
cd blog-backend
```

### Database

```bash
docker compose up -d
```

### Run Application

```bash
./mvnw spring-boot:run
```

Backend starts at:

```text
http://localhost:8080
```

---

## API Endpoints

### Authentication

```http
POST /api/v1/auth/login
```

### Posts

```http
GET    /api/v1/posts
GET    /api/v1/posts/{id}
POST   /api/v1/posts
PUT    /api/v1/posts/{id}
DELETE /api/v1/posts/{id}
GET    /api/v1/posts/drafts
```

### Categories

```http
GET    /api/v1/categories
POST   /api/v1/categories
DELETE /api/v1/categories/{id}
```

### Tags

```http
GET    /api/v1/tags
POST   /api/v1/tags
DELETE /api/v1/tags/{id}
```

---

## Security

- Stateless Authentication
- JWT Access Token
- Password Encryption
- Route Protection
- Spring Security Filters

---

## Testing

Uses:

- JUnit
- Spring Boot Test
- H2 In-Memory Database

```bash
./mvnw test
```

---

## Future Improvements

- Refresh Tokens
- Full Text Search
- Redis Cache
- Testcontainers
- CI/CD Pipeline
- Swagger/OpenAPI

---

## Author

Radman Hayati
