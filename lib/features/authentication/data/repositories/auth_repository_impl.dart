import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/authentication/data/datasources/auth_local_datasource.dart';
import 'package:fleetflow/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:fleetflow/features/authentication/domain/entities/driver_session.dart';
import 'package:fleetflow/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this._localDataSource,
    required this._remoteDataSource,
  });

  final AuthLocalDataSource _localDataSource;
  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<Result<DriverSession?>> getCurrentSession() async {
    try {
      final session = await _localDataSource.getCurrentSession();
      if (session == null || !session.isLoggedIn || !session.rememberMe) {
        return const Success(null);
      }
      return Success(session);
    } catch (error) {
      return ResultFailure(
        DatabaseFailure('Failed to load driver session: $error'),
      );
    }
  }

  @override
  Future<Result<DriverSession>> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    try {
      final remoteUser = await _remoteDataSource.authenticate(
        email: email,
        password: password,
      );
      final session = await _localDataSource.saveLoggedInSession(
        email: remoteUser.email,
        rememberMe: rememberMe,
      );
      return Success(session);
    } on AuthFailure catch (failure) {
      return ResultFailure(failure);
    } catch (error) {
      return ResultFailure(UnexpectedFailure('Unable to sign in: $error'));
    }
  }

  @override
  Future<Result<DriverSession>> loginDemo({required bool rememberMe}) {
    return login(
      email: AppConstants.demoDriverEmail,
      password: AppConstants.demoDriverPassword,
      rememberMe: rememberMe,
    );
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _localDataSource.clearSession();
      return const Success(null);
    } catch (error) {
      return ResultFailure(DatabaseFailure('Failed to sign out: $error'));
    }
  }
}
