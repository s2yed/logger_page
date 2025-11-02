import 'dart:developer' as dev;
import 'package:learn_php_base/logger/app_logger.dart';

class ApiLogger {
  static bool includeResponse = true; // دائمًا نسجل، مش بس في debug

  /// سجل بداية الاتصال
  static void start({
    required String endpoint,
    String method = 'GET',
    Map<String, String>? headers,
    dynamic body,
  }) {
    final time = DateTime.now();
    final logData = {
      'uid': AppLogger().newUid(),
      'event': 'API Start',
      'endpoint': endpoint,
      'method': method,
      'headers': headers,
      'body': body,
      'time': time.toIso8601String(),
    };

    // Console
    dev.log('API START: $endpoint', name: 'API', time: time);
    print(logData);

    // سجل في ملف
    AppLogger().logPage(logData);
  }

  /// سجل نهاية الاتصال (نجاح أو فشل)
  static void end({
    required String endpoint,
    required int statusCode,
    required DateTime startTime,
    bool isError = false,
    dynamic response,
  }) {
    final endTime = DateTime.now();
    final duration = endTime.difference(startTime).inMilliseconds;

    final logData = {
      'uid': AppLogger().newUid(),
      'event': isError ? 'API Error' : 'API Success',
      'endpoint': endpoint,
      'statusCode': statusCode,
      'durationMs': duration,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      if (includeResponse) 'response': response,
    };

    // Console
    dev.log('${isError ? "API ERROR" : "API SUCCESS"}: $endpoint ($duration ms)',
        name: 'API', time: endTime, level: isError ? 1000 : 0);
    print(logData);

    // سجل في ملف
    AppLogger().logPage(logData);
  }
}
