# FleetFlow Architecture

## Overview

FleetFlow uses a **feature-first Clean Architecture** designed so that business rules and domain entities remain completely independent of Flutter UI widgets, Drift SQLite tables, and Dio HTTP transport.

## Layer Responsibilities

1. **Domain Layer (`domain/`)**
   - **Entities**: Immutable Freezed classes (`Shipment`, `DriverSession`, `DriverProfile`, `DashboardStats`, `ProofOfDelivery`, `TrackingRoute`).
   - **Business Rules**: Pure Dart rule engines (`ShipmentStatusRules`) enforcing allowed status transitions.
   - **Repository Interfaces**: Abstract contracts (`ShipmentRepository`, `AuthRepository`, `ProfileRepository`).
   - **Use Cases**: Single-responsibility operations (`AcceptShipmentUseCase`, `ConfirmPickupUseCase`, `CompleteDeliveryUseCase`, `CalculateDashboardStatsUseCase`, etc.).

2. **Data Layer (`data/`)**
   - **Local Data Sources**: Drift SQLite queries and reactive streams (`ShipmentLocalDataSource`, `AuthLocalDataSource`).
   - **Remote Data Sources**: Dio-backed abstractions (`ShipmentRemoteDataSource`, `AuthRemoteDataSource`) currently implemented with offline-safe mock/passthrough adapters.
   - **DTOs & Mappers**: `ShipmentDto` (`json_serializable` + `freezed`) for future REST serialization.
   - **Repository Implementations**: Coordinate local persistence, remote sync boundaries, and typed `Result<T>` error mapping.

3. **Presentation Layer (`presentation/`)**
   - **Providers / Controllers**: Riverpod `Notifier`, `StreamProvider`, and derived `Provider`s managing UI/workflow state.
   - **Screens & Widgets**: Declarative `material_ui` views with zero embedded business rules.

## Application Architecture Diagram

```mermaid
flowchart TB
  subgraph Presentation["Presentation Layer (Riverpod + material_ui + GoRouter)"]
    Screens["Screens & Reusable Widgets"]
    Providers["Riverpod Notifiers & StreamProviders"]
    Screens --> Providers
  end

  subgraph Domain["Domain Layer (Pure Dart)"]
    UseCases["Use Cases"]
    Rules["ShipmentStatusRules"]
    Repos["Repository Interfaces"]
    Entities["Freezed Entities"]
    UseCases --> Rules
    UseCases --> Repos
    UseCases --> Entities
  end

  subgraph Data["Data Layer"]
    RepoImpl["Repository Implementations"]
    LocalDS["Drift Local Data Sources"]
    RemoteDS["Dio Remote Abstractions"]
    DB[("SQLite (Drift)")]
    API["REST API (Simulated POC)"]
    RepoImpl --> LocalDS
    RepoImpl --> RemoteDS
    LocalDS --> DB
    RemoteDS --> API
  end

  Providers --> UseCases
  RepoImpl -. implements .-> Repos
```

## Reactive Data Flow Diagram

```mermaid
sequenceDiagram
  actor Driver
  participant UI as ShipmentDetailsScreen
  participant Ctrl as DeliveryWorkflowController
  participant UC as AcceptShipmentUseCase
  participant Repo as ShipmentRepositoryImpl
  participant DB as Drift SQLite
  participant Stream as shipmentsStreamProvider

  Driver->>UI: Tap "Accept Shipment" & Confirm
  UI->>Ctrl: advanceWorkflow(shipment)
  Ctrl->>UC: call(shipment.id)
  UC->>Repo: getShipmentById(id)
  Repo-->>UC: Success(Shipment[assigned])
  UC->>UC: ShipmentStatusRules.canTransition(assigned, accepted)
  UC->>Repo: transitionStatus(accepted)
  Repo->>DB: Transaction: UPDATE shipments + INSERT shipment_events
  DB-->>Stream: Emit updated shipment list & details
  Stream-->>UI: Reactive UI rebuild (Status: Accepted)
  Repo-->>Ctrl: Success(updatedShipment)
  Ctrl-->>UI: Show confirmation snackbar
```
