# Contributing to FleetFlow

Thank you for your interest in contributing to **FleetFlow – Logistics & Delivery Management**!

## Development Workflow

1. **Fork & Clone** the repository and create a feature branch from `main`:
   ```bash
   git checkout -b feat/your-feature-name
   ```
2. **Follow Clean Architecture**:
   - Keep `domain/` pure Dart with zero Flutter/UI or database dependencies.
   - Put business rules and state-transition validations in `domain/rules/` and `domain/usecases/`.
   - Keep `presentation/` widgets declarative and delegate state mutations to Riverpod notifiers.
3. **Code Generation**:
   Whenever you modify Freezed models, JSON DTOs, or Drift tables, regenerate code:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. **Quality Checks**:
   Ensure formatting, static analysis, and all tests pass before opening a pull request:
   ```bash
   dart format --output=none --set-exit-if-changed .
   flutter analyze
   flutter test
   ```

## Pull Request Guidelines

- Keep pull requests focused and concise.
- Add unit tests for domain rules/use cases and widget tests for new UI flows.
- Never commit API keys, secrets, credentials, or private customer data.
