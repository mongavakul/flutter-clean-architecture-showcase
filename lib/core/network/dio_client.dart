import 'package:dio/dio.dart';
import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/errors/failures.dart';

/// Abstraction over HTTP networking so a real REST API can replace the
/// simulated remote layer without modifying domain or presentation code.
abstract interface class ApiClient {
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  });

  Future<Map<String, dynamic>> post(String path, {Object? data});

  Future<Map<String, dynamic>> patch(String path, {Object? data});
}

/// Configured Dio client ready for production REST integration.
class DioApiClient implements ApiClient {
  DioApiClient({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: AppConstants.apiBaseUrl,
              connectTimeout: AppConstants.apiTimeout,
              receiveTimeout: AppConstants.apiTimeout,
              headers: const {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
              },
            ),
          ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['X-Client-App'] =
              '${AppConstants.appName}/${AppConstants.appVersion}';
          handler.next(options);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }

  final Dio _dio;

  @override
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
      );
      return response.data ?? <String, dynamic>{};
    } on DioException catch (error) {
      throw NetworkFailure(
        error.message ?? 'Network GET request failed for $path',
        code: error.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<Map<String, dynamic>> post(String path, {Object? data}) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(path, data: data);
      return response.data ?? <String, dynamic>{};
    } on DioException catch (error) {
      throw NetworkFailure(
        error.message ?? 'Network POST request failed for $path',
        code: error.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<Map<String, dynamic>> patch(String path, {Object? data}) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(path, data: data);
      return response.data ?? <String, dynamic>{};
    } on DioException catch (error) {
      throw NetworkFailure(
        error.message ?? 'Network PATCH request failed for $path',
        code: error.response?.statusCode?.toString(),
      );
    }
  }
}
