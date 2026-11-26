import 'package:flutter/foundation.dart';
import 'package:iran_shop_hub/core/analytics/crash_log_entry.dart';

export 'crash_log_entry.dart';
export 'firebase_crash_reporting_service.dart';

abstract interface class CrashReportingService {
  ValueListenable<List<CrashLogEntry>> get recentErrors;

  void installGlobalHandlers();

  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
    bool fatal = false,
  });
}
