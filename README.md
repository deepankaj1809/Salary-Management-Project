# Incubyte Salary Management Kata

This repository contains an API-only Ruby on Rails application built as part of the
Incubyte Software Craftsperson (ROR) hiring assessment.

The project demonstrates strict Test-Driven Development (TDD), clean API design,
and production-ready backend engineering practices.

---

## Problem Overview

The application manages employees and their salaries with the following features:

- Employee CRUD operations
- Salary calculation with country-based deductions
- Salary metrics by country and job title

This is an API-only application and does not include any UI.

---

## Tech Stack

- Ruby 3.2.2
- Ruby on Rails 8.0.4
- RSpec
- SQLite3

---

## Environment Versions

- Ruby: 3.2.2
- Rails: 8.0.4
- Database: SQLite3

---

## Features Implemented

### Employee CRUD API

Employee attributes:
- full_name
- job_title
- country
- salary

Endpoints:
- GET    /employees
- POST   /employees
- GET    /employees/:id
- PUT    /employees/:id
- DELETE /employees/:id

---

### Salary Calculation Endpoint

Endpoint:
- GET /employees/:id/salary

Deduction Rules:
- India: 10% TDS
- United States: 12% TDS
- All other countries: No deduction

Sample Response:
{
  "gross_salary": 100000,
  "deduction": 10000,
  "net_salary": 90000
}

---

### Salary Metrics Endpoints

Country-wise metrics:
- GET /employees/metrics/country?country=India

Returns:
- Minimum salary
- Maximum salary
- Average salary

Job title-wise metrics:
- GET /employees/metrics/job_title?job_title=Engineer

Returns:
- Average salary for the job title

---

## Testing & TDD

This project strictly follows Test-Driven Development (TDD).

TDD Workflow:
1. Write failing tests (RED)
2. Implement minimal code to pass tests (GREEN)
3. Refactor when required

The commit history clearly reflects RED → GREEN cycles.

Run tests:
bundle exec rspec

---

## AI Usage Disclosure

AI tools were used intentionally to:
- Generate Rails boilerplate
- Validate TDD workflows
- Improve documentation clarity

All business logic, architectural decisions, and final implementations were
manually reviewed and written to ensure production readiness.

---

## Getting Started

### System Dependencies

- Ruby 3.2.2
- Bundler
- SQLite3
- Node.js (for Rails runtime dependencies)

---

### Setup Instructions

Install dependencies:
bundle install

Create database:
rails db:create

Run migrations:
rails db:migrate

Run test suite:
bundle exec rspec

Start server:
rails server

API available at:
http://localhost:3000

---

## Services

This application does not rely on external services.
- No background job queues
- No cache servers
- No search engines

---

## Deployment

This project is intended for local execution and code review as part of a hiring
assessment. No deployment configuration is included.

---

## Key Engineering Practices

- API-first design
- RESTful conventions
- Clean separation of concerns
- Test-driven development
- Meaningful commit history
- Production-quality error handling

---

## Final Notes

This submission reflects a real-world backend development approach:
- Tests first
- Minimal and clean implementations
- Clear and traceable code evolution

## API Usage Examples (cURL)

Below are example cURL commands to interact with the API.

---

### Create an Employee

Request:
curl -X POST http://localhost:3000/employees \
-H "Content-Type: application/json" \
-d '{
  "employee": {
    "full_name": "John Doe",
    "job_title": "Engineer",
    "country": "India",
    "salary": 100000
  }
}'

Response:
{
  "id": 1,
  "full_name": "John Doe",
  "job_title": "Engineer",
  "country": "India",
  "salary": 100000,
  "created_at": "2026-01-15T12:00:00Z",
  "updated_at": "2026-01-15T12:00:00Z"
}

---

### Get All Employees

Request:
curl http://localhost:3000/employees

Response:
[
  {
    "id": 1,
    "full_name": "John Doe",
    "job_title": "Engineer",
    "country": "India",
    "salary": 100000
  }
]

---

### Get Employee by ID

Request:
curl http://localhost:3000/employees/1

Response:
{
  "id": 1,
  "full_name": "John Doe",
  "job_title": "Engineer",
  "country": "India",
  "salary": 100000
}

---

### Calculate Salary

Request:
curl http://localhost:3000/employees/1/salary

Response:
{
  "gross_salary": 100000,
  "deduction": 10000,
  "net_salary": 90000
}

---

### Salary Metrics by Country

Request:
curl "http://localhost:3000/employees/metrics/country?country=India"

Response:
{
  "country": "India",
  "min_salary": 100000,
  "max_salary": 100000,
  "avg_salary": 100000.0
}

---

### Salary Metrics by Job Title

Request:
curl "http://localhost:3000/employees/metrics/job_title?job_title=Engineer"

Response:
{
  "job_title": "Engineer",
  "avg_salary": 100000.0
}

### Author

Deepankaj
