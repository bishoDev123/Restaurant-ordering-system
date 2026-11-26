# Database Execution Guide

## 1. Prerequisites

Before executing the project, ensure that:

- Oracle Database is installed and running.
- SQL Developer or SQL*Plus is available.
- The DBA account is accessible.
- Required project users have been created.
- The project repository has been cloned locally.

## 2. User Responsibilities

| User | Responsibility |
|---|---|
| DBA | Creates Manager and custom Role. |
| Manager | Creates User 1 and User 2 and grants privileges. |
| User 1 | Creates project tables and database objects. |
| User 2 | Inserts order records and participates in concurrency tests. |

## 3. Execution Order

### Phase 1 — Security Setup

Execute the security scripts as the appropriate administrative users.

1. Create Manager.
2. Create the custom Role.
3. Create User 1 and User 2.
4. Grant required privileges.
5. Verify privileges.
6. Modify User 2 and retrieve session information.

### Phase 2 — Database Setup

Connect as User 1.

1. Create tables.
2. Create sequences.
3. Create constraints.
4. Insert MenuItems and Customers reference data.
5. Create the Orders logging trigger.

Connect as User 2 and insert at least five valid Orders records.

### Phase 3 — Database Logic

Connect as User 1.

1. Create the three functions.
2. Create PLACE_ORDER.
3. Create the reporting block.
4. Create the additional analytical query.
5. Create the two views.

### Phase 4 — Testing

Execute the test scripts.

Verify:
- Function return values.
- Stored procedure success and error cases.
- Trigger logging.
- View contents.
- Report output.
- Constraint enforcement.

### Phase 5 — Concurrency Demonstrations

Open multiple independent database sessions.

1. Perform the blocking demonstration.
2. Identify the blocking and waiting sessions.
3. Perform the deadlock demonstration.
4. Capture ORA-00060.

Follow the instructions in the concurrency folder.

## 4. Important Execution Notes

- Always connect using the correct database user.
- Execute scripts in the specified order.
- Use separate sessions for blocking and deadlock demonstrations.
- Do not commit transactions prematurely during concurrency tests.
- Do not execute the concurrency scripts as one sequential script.
- Ensure reference data exists before testing functions and reports.
- Review execution output before considering a script successful.

## 5. Evidence Collection

Store screenshots and execution output in the corresponding folder under `evidence/`.

Evidence should clearly demonstrate:
- Successful object creation.
- Successful test executions.
- Expected errors.
- Required privilege grants.
- Blocking and deadlock behavior.

## 6. Final Verification

Before submission, ensure all assignment requirements have been implemented and demonstrated.

The final project must be reproducible from the provided scripts and instructions.5