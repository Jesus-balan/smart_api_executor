import 'package:smart_api_executor/src/api_result.dart';

class ApiExecutor {
  static Future<ApiResult<T>> execute<T>({
    required Future<T> Function() action,
    bool Function(Object error)? isNoInternet,
    Object Function(Object error)? mapError,
    int retry = 0,
    Duration? timeout,
    bool log = false,
  }) async {
    int attempt = 0;

    while (true) {
      try {
        Future<T> future = action();

        if (timeout != null) {
          future = future.timeout(timeout);
        }

        final data = await future;

        if (log) {
          // ignore: avoid_print
          print('[ApiExecutor] Success');
        }

        return ApiResult.success(data);
      } catch (e) {
        if (log) {
          // ignore: avoid_print
          print('[ApiExecutor] Error: $e');
        }

        final error = mapError?.call(e) ?? e;

        if (isNoInternet?.call(e) == true) {
          return ApiResult.noInternet(error);
        }

        if (attempt >= retry) {
          return ApiResult.failure(error);
        }

        attempt++;
      }
    }
  }
}