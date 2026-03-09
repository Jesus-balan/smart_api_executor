import 'package:smart_api_executor/src/api_status.dart';

class ApiResult<T> {
  final ApiStatus status;
  final T? data;
  final Object? error;

  const ApiResult._({
    required this.status,
    this.data,
    this.error,
  });

  factory ApiResult.initial() =>
      const ApiResult._(status: ApiStatus.initial);

  factory ApiResult.loading() =>
      const ApiResult._(status: ApiStatus.loading);

  factory ApiResult.success(T data) =>
      ApiResult._(status: ApiStatus.success, data: data);

  factory ApiResult.failure(Object error) =>
      ApiResult._(status: ApiStatus.failure, error: error);

  factory ApiResult.noInternet(Object error) =>
      ApiResult._(status: ApiStatus.noInternet, error: error);

  /// 🔥 Developer-friendly result handler
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function(T data) success,
    required R Function(Object error) failure,
    required R Function(Object error) noInternet,
  }) {
    switch (status) {
      case ApiStatus.initial:
        return initial();
      case ApiStatus.loading:
        return loading();
      case ApiStatus.success:
        return success(data as T);
      case ApiStatus.failure:
        return failure(error!);
      case ApiStatus.noInternet:
        return noInternet(error!);
    }
  }
}