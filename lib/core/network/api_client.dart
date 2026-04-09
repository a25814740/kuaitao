import 'package:dio/dio.dart';
import 'package:kuaitao/core/env/env_config.dart';

class ApiClient {
  final Dio _dio;

  ApiClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: EnvConfig.apiBaseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // TODO: Add auth token to headers
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          // TODO: Standardized error parsing
          return handler.next(e);
        },
      ),
    );
  }

  Future<Response<T>> get<T>(String path, {Map<String, dynamic>? queryParameters}) async {
    if (EnvConfig.useMock) {
      return _mockResponse<T>(path);
    }
    return _dio.get<T>(path, queryParameters: queryParameters);
  }

  Future<Response<T>> post<T>(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    if (EnvConfig.useMock) {
       return _mockResponse<T>(path);
    }
    return _dio.post<T>(path, data: data, queryParameters: queryParameters);
  }

  Future<Response<T>> _mockResponse<T>(String path) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Provide some mock data based on the path
    return Response(
      requestOptions: RequestOptions(path: path),
      data: {'status': 'success', 'data': 'mocked data for $path'} as T,
      statusCode: 200,
    );
  }
}
