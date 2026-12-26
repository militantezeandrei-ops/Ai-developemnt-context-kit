<!-- Tier 3 (Cold) | Budget: max 100 lines | Boundaries & data flow only; link to code. -->
# Architecture

## System Overview
<!-- 2-3 lines explaining the overall architecture style and runtime topology. -->

## Module Boundaries
| Module | Owns | Must Not Depend On |
| :--- | :--- | :--- |
| <!-- e.g., `domain/` --> | <!-- Core business rules --> | <!-- HTTP / UI / DB drivers --> |
| <!-- e.g., `api/` --> | <!-- Request validation & transport --> | <!-- Direct SQL outside repos --> |

## Core Data Flows
- **Primary Flow:** `Client -> Entry/Router -> Service -> Storage -> Response`
- **Async / Background (if any):** <!-- Queues, cron, webhooks -->

## Auth & Security Boundaries
- **Authentication:** <!-- Where identity is verified -->
- **Authorization:** <!-- Where permissions / tenancy are enforced -->
- **Trust Boundaries:** <!-- External APIs, webhooks, user input validation -->

## External Integrations
| Service | Purpose | Wrapper File |
| :--- | :--- | :--- |
| <!-- e.g., Stripe --> | <!-- Billing --> | `<!-- path -->` |
