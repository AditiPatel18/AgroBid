# Task 01.01 — Project Setup & Monorepo Structure

**Priority:** MVP (`Must`)  
**SRS References:** Section 1.3, 2.4, 3.2.6, 3.3.3

## Objective and Scope
Initialize the AgroBid project repository with a clean, modular structure separating the web frontend, backend API/services, database migrations, and shared contracts/types so that account management, lot management, inspection, auction, logistics, and settlement can be maintained independently.

## Detailed Implementation Requirements
- Set up a modular repository layout (e.g., `frontend/`, `backend/`, `docs/`).
- Configure environment variable management (`.env.example`) for database connection, cache/coordination store, object storage, and auth secrets.
- Configure HTTPS enforcement for deployed environments (SRS 3.2.3, 3.3.4).
- Set up linting, formatting, and test runner scaffolding for both frontend and backend.

## Relevant Components
- **Frontend:** React.js responsive web application root.
- **Backend:** Java Spring Boot modular API server with service-layer separation.
- **Database & Cache:** PostgreSQL (durable source of truth) + Redis (live auction coordination/cache).
- **Real-time:** Spring WebSockets / STOMP for live auction updates.
- **Optional AI Service:** Python microservice (isolated, advisory-only).

## Dependencies
- None (initial task).

## Expected Outcome
A runnable, empty-shell project with working build, lint, and test commands, ready for database schema and API implementation.

## Acceptance Criteria and Testing Requirements
- Repository builds and starts locally without errors.
- Environment configuration template is documented.
- Health-check endpoint (`GET /health`) returns `200 OK` with server timestamp.

## Unresolved Decisions
- Exact frontend framework, backend framework, and hosting provider (SRS 3.3.3).
