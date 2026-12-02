import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/core/network/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the singleton local Drift SQLite database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Provides the configured REST API client abstraction.
final apiClientProvider = Provider<ApiClient>((ref) {
  return DioApiClient();
});
