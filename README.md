# Distributed System Project

## Project Title

Seat Reservation with Expiring Holds and Saga-Based Payment Rollback for Bus/Air Ticketing

## Architecture

This project consists of three independent microservices:

1. Inventory Service
2. Booking Service
3. Payment and Notification Service

An API Gateway provides a single entry point.

RabbitMQ handles asynchronous communication between services.

## Technology Stack

- Node.js
- Express.js
- PostgreSQL
- RabbitMQ
- Docker
- Docker Compose

## Project Structure

- services/: Domain microservices
- gateway/: API Gateway
- infrastructure/: Infrastructure configuration
- contracts/: OpenAPI specifications
- docs/: Architecture and documentation
- scripts/: Automation and testing scripts
