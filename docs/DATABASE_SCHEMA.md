# Local Database Schema (Drift / SQLite)

FleetFlow persists all driver session state, shipments, lifecycle events, and Proof of Delivery records in a local SQLite database managed by **Drift** (`lib/core/database/app_database.dart`).

## Entity-Relationship Diagram

```mermaid
erDiagram
  DRIVERS {
    TEXT id PK
    TEXT name
    TEXT email
    TEXT phone
    TEXT vehicle_model
    TEXT vehicle_plate
    TEXT license_number
    BOOLEAN is_online
    BOOLEAN remember_me
    BOOLEAN is_logged_in
    INTEGER base_total_deliveries
    INTEGER base_completed_deliveries
  }

  SHIPMENTS {
    TEXT id PK
    TEXT reference_number
    TEXT customer_id
    TEXT customer_name
    TEXT customer_phone
    TEXT customer_email
    TEXT pickup_hub_name
    TEXT pickup_address
    REAL pickup_lat
    REAL pickup_lng
    TEXT delivery_address
    REAL delivery_lat
    REAL delivery_lng
    TEXT package_description
    REAL package_weight_kg
    INTEGER package_count
    TEXT delivery_instructions
    TEXT priority
    TEXT status
    DATETIME expected_delivery_at
    INTEGER estimated_duration_minutes
    REAL distance_km
    TEXT failure_reason
    DATETIME updated_at
    DATETIME created_at
  }

  SHIPMENT_EVENTS {
    TEXT id PK
    TEXT shipment_id FK
    TEXT status
    TEXT title
    TEXT description
    DATETIME timestamp
    REAL latitude
    REAL longitude
  }

  PROOF_OF_DELIVERIES {
    TEXT id PK
    TEXT shipment_id FK
    TEXT customer_name
    TEXT receiver_name
    TEXT notes
    TEXT signature_points_json
    TEXT photo_path
    DATETIME captured_at
  }

  SHIPMENTS ||--o{ SHIPMENT_EVENTS : "records"
  SHIPMENTS ||--o| PROOF_OF_DELIVERIES : "completes_with"
```

## Seeding Strategy

On first database creation (`MigrationStrategy.onCreate`), `DatabaseSeeder` populates:
- 1 demo driver (`DRV-2048` – Marcus Vance).
- 12 Bay Area shipments across 6 customers and 3 pickup hubs covering all 8 `ShipmentStatus` values.
- Historical timeline events and 3 sample Proof of Delivery records for already-delivered shipments.
