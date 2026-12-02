import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/authentication/domain/entities/driver_session.dart';

/// Contract for driver authentication and local session persistence.
abstract interface class AuthRepository {
  Future<Result<DriverSession?>> getCurrentSession();

  Future<Result<DriverSession>> login({
    required String email,
    required String password,
    required bool rememberMe,
  });

  Future<Result<DriverSession>> loginDemo({required bool rememberMe});

  Future<Result<void>> logout();
}
