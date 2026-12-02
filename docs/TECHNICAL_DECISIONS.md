# Technical Decisions

## ADR-001: Riverpod 3 (`Notifier` / `StreamProvider`) for State Management
- **Decision**: Use `flutter_riverpod` (`^3.5.0`) with modern `Notifier`, `StreamProvider`, and derived `Provider`s instead of legacy `StateNotifier` or `ChangeNotifier`.
- **Rationale**: Compile-safe dependency injection, granular reactive rebuilds from Drift SQLite streams, and trivial provider overrides in widget/unit tests (`appDatabaseProvider.overrideWithValue(...)`).

## ADR-002: Drift (SQLite) Over Shared Preferences or Raw SQL
- **Decision**: Use `drift` + `drift_flutter` for all local persistence.
- **Rationale**: Provides type-safe SQL queries, atomic transactions (e.g., saving POD + updating shipment status + appending timeline event together), reactive `.watch()` streams, and zero-setup in-memory testing via `NativeDatabase.memory()`.

## ADR-003: Pure Domain State Machine (`ShipmentStatusRules`)
- **Decision**: Centralize shipment workflow transitions in a static pure-Dart rule class enforced by both use cases and repository implementations.
- **Rationale**: Prevents UI widgets from hardcoding transition rules, guarantees consistent button labels and error messages, and enables 100% unit test coverage without UI or DB overhead.

## ADR-004: Custom `SignaturePad` Widget Over Third-Party Signature Packages
- **Decision**: Implement `SignaturePad` directly with `GestureDetector` and `CustomPainter` backed by serializable `SignaturePoint` coordinates.
- **Rationale**: Eliminates third-party package maintenance/API-deprecation risk, keeps stroke vectors easily persisted as JSON in Drift, and makes gesture testing deterministic in `flutter_test`.

## ADR-005: `flutter_map` + OpenStreetMap with Simulated Local Waypoints
- **Decision**: Use `flutter_map` with OpenStreetMap public tiles and `GetTrackingRouteUseCase` generating local curved waypoints.
- **Rationale**: Satisfies map visualization without paid map SDKs, API keys, or misleading claims of live GPS navigation.

## ADR-006: `package:material_ui/material_ui.dart` (Flutter 3.50+)
- **Decision**: Import `package:material_ui/material_ui.dart` across presentation and theme files.
- **Rationale**: In Flutter 3.50.1 (`Dart 3.14`), `package:flutter/material.dart` is marked deprecated in favor of `package:material_ui/material_ui.dart`. Using the non-deprecated package ensures zero analyzer warnings.
