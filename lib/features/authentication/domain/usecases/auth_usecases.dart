import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/authentication/domain/entities/driver_session.dart';
import 'package:fleetflow/features/authentication/domain/repositories/auth_repository.dart';

class GetSessionUseCase {
  const GetSessionUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<DriverSession?>> call() => _repository.getCurrentSession();
}

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<DriverSession>> call({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty || !trimmedEmail.contains('@')) {
      return const ResultFailure(
        ValidationFailure('Please enter a valid driver email address.'),
      );
    }
    if (password.trim().length < 6) {
      return const ResultFailure(
        ValidationFailure('Password must be at least 6 characters.'),
      );
    }
    return _repository.login(
      email: trimmedEmail,
      password: password,
      rememberMe: rememberMe,
    );
  }
}

class LoginDemoUseCase {
  const LoginDemoUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<DriverSession>> call({bool rememberMe = true}) {
    return _repository.loginDemo(rememberMe: rememberMe);
  }
}

class LogoutUseCase {
  const LogoutUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call() => _repository.logout();
}
