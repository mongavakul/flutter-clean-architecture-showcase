import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/network/dio_client.dart';

/// Remote authentication abstraction backed by [ApiClient] for future REST API
/// integration, simulated locally for the offline-ready POC.
abstract interface class AuthRemoteDataSource {
  Future<({String driverId, String name, String email})> authenticate({
    required String email,
    required String password,
  });
}

class MockAuthRemoteDataSource implements AuthRemoteDataSource {
  MockAuthRemoteDataSource(this._apiClient);

  // Kept injected to demonstrate clean Dio wiring for future REST integration.
  // ignore: unused_field
  final ApiClient _apiClient;

  @override
  Future<({String driverId, String name, String email})> authenticate({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));

    final normalizedEmail = email.trim().toLowerCase();
    final isDemoCreds =
        normalizedEmail == AppConstants.demoDriverEmail &&
        password == AppConstants.demoDriverPassword;

    if (!isDemoCreds) {
      throw const AuthFailure(
        'Invalid credentials. Use demo account driver@fleetflow.io / password123.',
      );
    }

    return (
      driverId: AppConstants.demoDriverId,
      name: AppConstants.demoDriverName,
      email: AppConstants.demoDriverEmail,
    );
  }
}
