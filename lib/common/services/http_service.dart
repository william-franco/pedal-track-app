import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

typedef HttpResult = ({int? statusCode, Object? data, String? error});

abstract interface class HttpService {
  Future<HttpResult> getData({
    required String path,
    dynamic data,
    bool useAuth = true,
  });
  Future<HttpResult> postData({
    required String path,
    dynamic data,
    bool useAuth = true,
  });
  Future<HttpResult> updateData({
    required String path,
    dynamic data,
    bool useAuth = true,
  });
  Future<HttpResult> deleteData({required String path, bool useAuth = true});
  Future<HttpResult> patchData({
    required String path,
    dynamic data,
    bool useAuth = true,
  });
  Future<HttpResult> headData({required String path, bool useAuth = true});
  Future<HttpResult> putData({
    required String path,
    dynamic data,
    bool useAuth = true,
  });

  void setAuthorizationToken(String token);
  void clearAuthorizationToken();

  void setBaseUrl(String baseUrl);
  void setTimeouts(Duration connectTimeout, Duration receiveTimeout);

  void addInterceptor(Interceptor interceptor);
  void removeAllInterceptors();
}

class HttpServiceImpl implements HttpService {
  final Dio _dioWithAuth = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  final Dio _dioWithoutAuth = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  HttpServiceImpl() {
    final commonInterceptor = InterceptorsWrapper(
      onRequest: (options, handler) {
        debugPrint('➡️ Request to: ${options.uri}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        debugPrint('✅ Response: ${response.statusCode}');
        return handler.next(response);
      },
      onError: (DioException e, handler) async {
        debugPrint('❌ Dio error: ${e.message}');
        int retryCount = 0;
        int maxRetries = 3;

        while (retryCount < maxRetries &&
            e.type == DioExceptionType.connectionTimeout) {
          retryCount++;
          debugPrint('⏳ Retrying ($retryCount/$maxRetries)...');
          try {
            final res = await _dioWithAuth.request(e.requestOptions.path);
            return handler.resolve(res);
          } catch (_) {}
        }
        return handler.next(e);
      },
    );

    _dioWithAuth.interceptors.add(commonInterceptor);
    _dioWithoutAuth.interceptors.add(commonInterceptor);
  }

  Dio _selectClient(bool useAuth) => useAuth ? _dioWithAuth : _dioWithoutAuth;

  HttpResult _handleResponse(Response response) =>
      (statusCode: response.statusCode, data: response.data, error: null);

  HttpResult _handleError(DioException error) => (
    statusCode: error.response?.statusCode,
    data: null,
    error: error.message,
  );

  HttpResult _handleGenericError(Object error) =>
      (statusCode: null, data: null, error: '$error');

  @override
  Future<HttpResult> getData({
    required String path,
    dynamic data,
    bool useAuth = true,
  }) async {
    try {
      final response = await _selectClient(useAuth).get(path, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return _handleGenericError(e);
    }
  }

  @override
  Future<HttpResult> postData({
    required String path,
    dynamic data,
    bool useAuth = true,
  }) async {
    try {
      final response = await _selectClient(useAuth).post(path, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return _handleGenericError(e);
    }
  }

  @override
  Future<HttpResult> updateData({
    required String path,
    dynamic data,
    bool useAuth = true,
  }) async {
    try {
      final response = await _selectClient(useAuth).put(path, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return _handleGenericError(e);
    }
  }

  @override
  Future<HttpResult> deleteData({
    required String path,
    bool useAuth = true,
  }) async {
    try {
      final response = await _selectClient(useAuth).delete(path);
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return _handleGenericError(e);
    }
  }

  @override
  Future<HttpResult> patchData({
    required String path,
    dynamic data,
    bool useAuth = true,
  }) async {
    try {
      final response = await _selectClient(useAuth).patch(path, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return _handleGenericError(e);
    }
  }

  @override
  Future<HttpResult> headData({
    required String path,
    bool useAuth = true,
  }) async {
    try {
      final response = await _selectClient(useAuth).head(path);
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return _handleGenericError(e);
    }
  }

  @override
  Future<HttpResult> putData({
    required String path,
    dynamic data,
    bool useAuth = true,
  }) async {
    return updateData(path: path, data: data, useAuth: useAuth);
  }

  @override
  void setAuthorizationToken(String token) {
    _dioWithAuth.options.headers['Authorization'] = 'Bearer $token';
  }

  @override
  void clearAuthorizationToken() {
    _dioWithAuth.options.headers.remove('Authorization');
  }

  @override
  void setBaseUrl(String baseUrl) {
    _dioWithAuth.options.baseUrl = baseUrl;
    _dioWithoutAuth.options.baseUrl = baseUrl;
  }

  @override
  void setTimeouts(Duration connectTimeout, Duration receiveTimeout) {
    _dioWithAuth.options
      ..connectTimeout = connectTimeout
      ..receiveTimeout = receiveTimeout;

    _dioWithoutAuth.options
      ..connectTimeout = connectTimeout
      ..receiveTimeout = receiveTimeout;
  }

  @override
  void addInterceptor(Interceptor interceptor) {
    _dioWithAuth.interceptors.add(interceptor);
    _dioWithoutAuth.interceptors.add(interceptor);
  }

  @override
  void removeAllInterceptors() {
    _dioWithAuth.interceptors.clear();
    _dioWithoutAuth.interceptors.clear();
  }
}
