# FleetFlow – Logistics & Delivery Management

**FleetFlow** is a production-quality Flutter proof-of-concept (POC) mobile application for delivery drivers and last-mile fleet operations, built with **Clean Architecture**, **Riverpod**, **go_router**, **Drift (SQLite)**, **Freezed**, **Dio**, and **flutter_map (OpenStreetMap)**.

---

## 1. Product Overview

FleetFlow empowers last-mile delivery drivers to manage their daily shift offline-first from a single mobile workspace:

- View assigned shipments and prioritize urgent deliveries.
- Track daily delivery KPIs and toggle Online/Offline dispatch availability.
- Execute the end-to-end delivery lifecycle with enforced status transitions.
- Capture digital Proof of Delivery (POD) with recipient signature and optional photo attachment.
- Visualize pickup, driver, and drop-off locations on OpenStreetMap using simulated route coordinates.
- Review delivery outcomes in a filterable Delivery History and manage driver/vehicle details.

---

## 2. Screen Walkthrough

> Note: This POC ships without pre-captured binary screenshot assets in `docs/images/`. Every screen below is fully implemented and executable via `flutter run`.

| Screen | Highlights |
| --- | --- |
| **Splash & Login** | Branded startup, email/password validation, password visibility toggle, remember-me persistence, one-tap Demo Driver Login |
| **Driver Dashboard** | Driver welcome banner, Online/Offline availability toggle, 4 KPI metric cards, Today's Delivery Progress bar, Upcoming Assignments, Recent Activity feed |
| **Shipments List** | Live search (reference, customer, address, package), horizontal status filter chips (8 statuses), Priority/ETA sort menu |
| **Shipment Details** | Full metadata, customer contact, pickup/dropoff locations, package specs, delivery instructions, vertical timeline, contextual workflow CTA + Issue reporting |
| **Proof of Delivery** | Customer & receiver name validation, delivery notes, interactive finger/mouse signature canvas, camera/gallery/sample photo attachment, confirmation dialog |
| **Route & Map** | OpenStreetMap tile layer (`flutter_map`), Pickup/Driver/Dropoff markers, multi-waypoint simulated polyline, active shipment switcher |
| **Delivery History** | Completed, Failed, and Cancelled deliveries with outcome filter chips and date-range menu |
| **Driver Profile** | Driver ID, contact info, vehicle & license details, lifetime performance metrics, availability switch, sign-out confirmation |

---

## 3. Features

- **Mock Driver Authentication**: Session persistence in SQLite with "Remember me" support and demo login.
- **Enforced Delivery State Machine**: Prevents invalid jumps (e.g., skipping from `Assigned` straight to `Delivered`) via pure domain rules (`ShipmentStatusRules`).
- **Local SQLite Persistence (Drift)**: Realistic pre-seeded dataset (12 shipments across all 8 statuses, 6 Bay Area customers, multiple pickup hubs, timeline events, and POD records). All status updates and captured PODs survive app restarts.
- **API-Ready Network Boundary**: `ApiClient` (`DioApiClient`) and `ShipmentDto` (`json_serializable`) decouple remote integration from domain and presentation layers.
- **Material 3 Design System**: Navy/blue SaaS palette, semantic status badges (green/orange/red/blue), rounded cards, and reusable loading/empty/error states.

---

## 4. Technology Stack

| Layer / Concern | Package / Technology |
| --- | --- |
| **Framework** | Flutter 3.50.1 / Dart 3.14.0 (`material_ui`) |
| **State Management** | `flutter_riverpod` (`^3.5.0`) |
| **Navigation** | `go_router` (`^18.1.5`) with `StatefulShellRoute.indexedStack` |
| **Local Persistence** | `drift` (`^2.35.4`) + `drift_flutter` (`^0.3.1`) (SQLite) |
| **Immutable Models & DTOs** | `freezed` (`^4.0.3`), `freezed_annotation`, `json_serializable` |
| **Networking Abstraction** | `dio` (`^5.11.1`) |
| **Maps** | `flutter_map` (`^8.4.0`) + `latlong2` (`^0.10.1`) + OpenStreetMap |
| **Media Capture** | `image_picker` (`^1.2.4`) |
| **Testing** | `flutter_test`, `mocktail` (`^1.0.5`), Drift `NativeDatabase.memory()` |
| **Code Quality** | `flutter_lints` (`^6.0.0`), `dart format` |

---

## 5. Architecture Explanation

FleetFlow implements **feature-first Clean Architecture** with strict inward dependency direction:

```text
Presentation (Screens, Widgets, Riverpod Notifiers)
        │
        ▼
Domain (Pure Entities, Repository Interfaces, Business Rules, Use Cases)
        ▲
        │
Data (Drift Local Data Source, Dio Remote Stub, DTO Mappers, Repository Impl)
```

For full architecture and data-flow diagrams, see:
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- [docs/DELIVERY_WORKFLOW.md](docs/DELIVERY_WORKFLOW.md)
- [docs/DATABASE_SCHEMA.md](docs/DATABASE_SCHEMA.md)
- [docs/TECHNICAL_DECISIONS.md](docs/TECHNICAL_DECISIONS.md)

---

## 6. Folder Structure

```text
lib/
  core/
    constants/        # AppConstants (demo credentials, map defaults, failure reasons)
    database/         # Drift AppDatabase tables & DatabaseSeeder
    di/               # Core Riverpod providers (appDatabaseProvider, apiClientProvider)
    errors/           # Sealed Failure hierarchy & Result<T>
    network/          # ApiClient interface & DioApiClient
    routing/          # GoRouter configuration & bottom navigation shell
    theme/            # AppColors & Material 3 AppTheme
    utils/            # DateFormatter helpers
    widgets/          # FleetCard, MetricStatCard, StateViews, dialogs, snackbars
  features/
    authentication/   # Splash, Login, session persistence
    dashboard/        # KPI calculations, progress, upcoming stops, activity feed
    shipments/        # Listing, filtering, details, timeline, history
    delivery/         # Workflow controller, Proof of Delivery, SignaturePad, failure dialog
    tracking/         # Simulated route calculation & OpenStreetMap screen
    profile/          # Driver profile, vehicle info, availability toggle
  main.dart
```

---

## 7. Application Workflow

1. **Splash → Login**: Restores local session if `rememberMe` and `isLoggedIn` are active; otherwise directs to Login.
2. **Dashboard**: Driver reviews daily totals, toggles availability Online/Offline, and taps an upcoming shipment.
3. **Delivery Progression**:
   `Assigned` → **Accept Shipment** → `Accepted` → **Mark as Picked Up** → `Picked Up` → **Start Delivery** → `In Transit` → **Mark Out for Delivery** → `Out for Delivery` → **Complete Delivery** → **Proof of Delivery** → `Delivered`.
4. **Exception Handling**: At active stages (`Accepted` through `Out for Delivery`), the driver can tap **Report Issue** to record a structured failure reason (`Failed`).

---

## 8. Setup Instructions

```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Regenerate Freezed, JSON, and Drift files
dart run build_runner build --delete-conflicting-outputs

# 3. Run the application on a connected device or simulator
flutter run
```

---

## 9. Demo Credentials

Use the **Demo Driver Login** button on the login screen, or enter:

- **Email**: `driver@fleetflow.io`
- **Password**: `password123`

*(Simulated local authentication only — no backend or paid API keys required.)*

---

## 10. Testing Instructions

```bash
# Format check
dart format --output=none --set-exit-if-changed lib test

# Static analysis
flutter analyze

# Run all unit and widget tests
flutter test
```

---

## 11. Future Enhancements

- Connect `DioApiClient` and `ShipmentRemoteDataSource` to a live dispatch REST/WebSocket backend with offline sync queue.
- Integrate real-time foreground/background GPS location streaming (`geolocator`) and turn-by-turn routing (OSRM/Valhalla).
- Add barcode/QR parcel scanning at pickup and drop-off checkpoints.
- Support dark mode theme and localized multi-language driver interfaces.
