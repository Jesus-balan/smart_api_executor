import 'package:test/test.dart';
import 'package:smart_api_executor/smart_api_executor.dart';

void main() {
  group('ApiExecutor Tests', () {
    test('returns success when action succeeds', () async {
      final result = await ApiExecutor.execute(
        action: () async => "Success",
      );

      expect(result.status, ApiStatus.success);
      expect(result.data, "Success");
      expect(result.error, null);
    });

    test('returns failure when action throws', () async {
      final result = await ApiExecutor.execute(
        action: () async => throw Exception("Error"),
      );

      expect(result.status, ApiStatus.failure);
      expect(result.data, null);
      expect(result.error, isA<Exception>());
    });

    test('returns noInternet when detected', () async {
      final result = await ApiExecutor.execute(
        action: () async => throw Exception("No Internet"),
        isNoInternet: (error) =>
            error.toString().contains("No Internet"),
      );

      expect(result.status, ApiStatus.noInternet);
    });
  });
}