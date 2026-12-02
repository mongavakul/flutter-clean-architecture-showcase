import 'package:fleetflow/core/di/core_providers.dart';
import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/features/authentication/data/datasources/auth_local_datasource.dart';
import 'package:fleetflow/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:fleetflow/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:fleetflow/features/authentication/domain/entities/driver_session.dart';
import 'package:fleetflow/features/authentication/domain/repositories/auth_repository.dart';
import 'package:fleetflow/features/authentication/domain/usecases/auth_usecases.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  return AuthLocalDataSource(ref.watch(appDatabaseProvider));
});

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return MockAuthRemoteDataSource(ref.watch(apiClientProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    localDataSource: ref.watch(authLocalDataSourceProvider),
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
  );
});

final getSessionUseCaseProvider = Provider<GetSessionUseCase>((ref) {
  return GetSessionUseCase(ref.watch(authRepositoryProvider));
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

final loginDemoUseCaseProvider = Provider<LoginDemoUseCase>((ref) {
  return LoginDemoUseCase(ref.watch(authRepositoryProvider));
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  return LogoutUseCase(ref.watch(authRepositoryProvider));
});

@immutable
class AuthState {
  const AuthState({
    this.session,
    this.isInitialized = false,
    this.isLoading = false,
    this.errorMessage,
  });

  final DriverSession? session;
  final bool isInitialized;
  final bool isLoading;
  final String? errorMessage;

  bool get isAuthenticated => session != null && session!.isLoggedIn;

  AuthState copyWith({
    DriverSession? session,
    bool clearSession = false,
    bool? isInitialized,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      session: clearSession ? null : (session ?? this.session),
      isInitialized: isInitialized ?? this.isInitialized,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    Future.microtask(restoreSession);
    return const AuthState();
  }

  Future<void> restoreSession() async {
    final result = await ref.read(getSessionUseCaseProvider).call();
    result.fold(
      onSuccess: (session) {
        state = state.copyWith(
          session: session,
          clearSession: session == null,
          isInitialized: true,
          clearError: true,
        );
      },
      onFailure: (failure) {
        state = state.copyWith(
          clearSession: true,
          isInitialized: true,
          errorMessage: failure.message,
        );
      },
    );
  }

  Future<Failure?> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(loginUseCaseProvider)
        .call(email: email, password: password, rememberMe: rememberMe);
    return result.fold(
      onSuccess: (session) {
        state = state.copyWith(
          session: session,
          isInitialized: true,
          isLoading: false,
          clearError: true,
        );
        return null;
      },
      onFailure: (failure) {
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
        return failure;
      },
    );
  }

  Future<Failure?> loginDemo({bool rememberMe = true}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(loginDemoUseCaseProvider)
        .call(rememberMe: rememberMe);
    return result.fold(
      onSuccess: (session) {
        state = state.copyWith(
          session: session,
          isInitialized: true,
          isLoading: false,
          clearError: true,
        );
        return null;
      },
      onFailure: (failure) {
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
        return failure;
      },
    );
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true, clearError: true);
    await ref.read(logoutUseCaseProvider).call();
    state = state.copyWith(
      clearSession: true,
      isInitialized: true,
      isLoading: false,
      clearError: true,
    );
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
