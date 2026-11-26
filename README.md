# Restaurant Ordering System

## Project Overview

This project involves designing and implementing an Oracle Database system for managing restaurant orders.

The system manages:
- Menu items and their availability.
- Customer information.
- Restaurant orders.
- Order processing and status tracking.
- Order reporting and sales analysis.

The project demonstrates Oracle database administration, SQL, PL/SQL programming, stored procedures, functions, triggers, views, and transaction management.

## Technologies

- Oracle Database
- SQL
- PL/SQL
- SQL Developer / SQL*Plus
- Git and GitHub

## Database Structure

The project consists of four main tables:

| Table | Description |
|---|---|
| MenuItems | Stores restaurant menu items, categories, prices and availability. |
| Customers | Stores customer information. |
| Orders | Stores customer orders and their processing status. |
| Orders_LOG | Records INSERT and UPDATE operations performed on Orders. |

## Team Assignments

| Issue | Responsibility | Assigned To |
|---|---|---|
| #1 | Database Administration and Security | TBD |
| #2 | Database Schema, Seed Data and Trigger | TBD |
| #3 | Database Functions | TBD |
| #4 | PLACE_ORDER Stored Procedure | TBD |
| #5 | Reports, Views and Analytical Queries | TBD |
| #6 | Blocking and Deadlock Demonstrations | TBD |

## Repository Structure

```text
restaurant-ordering-system/
├── README.md
├── docs/
├── database/
│   ├── 01_security/
│   ├── 02_schema/
│   ├── 03_functions/
│   ├── 04_procedures/
│   ├── 05_reporting/
│   ├── 06_concurrency/
│   └── run_all.sql
├── tests/
├── evidence/
└── .gitignore
```

## Getting Started

1. Read `docs/database-design.md` to understand the agreed database structure.
2. Read `docs/project-requirements.md` for the project requirements.
3. Follow `docs/execution-guide.md` when setting up and executing the database.
4. Refer to `docs/team-assignments.md` for responsibilities and deliverables.

## Development Guidelines

- Follow the agreed database naming conventions.
- Do not modify shared database structures without coordinating with the schema owner.
- Keep object creation scripts separate from testing scripts.
- Test all database objects before submitting a Pull Request.
- Include execution evidence for the assigned requirements.
- Never commit actual database passwords or credentials.

## Project Status

**Status:** In Development

**Database:** Oracle

**Team Members:** 6