import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

class CrashLogEntry extends Equatable {
  const CrashLogEntry({
    required this.message,
    required this.fatal,
    required this.timestamp,
    required this.forwardedToCrashlytics,
    this.stackTrace,
  });

  final String message;
  final bool fatal;
  final DateTime timestamp;
  final bool forwardedToCrashlytics;
  final String? stackTrace;

  @override
  List<Object?> get props => [
        message,
        fatal,
        timestamp,
        forwardedToCrashlytics,
        stackTrace,
      ];
}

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

@Singleton(as: CrashReportingService)
class FirebaseCrashReportingService implements CrashReportingService {
  FirebaseCrashReportingService({required this._firebaseAvailable});

  final bool _firebaseAvailable;
  final ValueNotifier<List<CrashLogEntry>> _errors = ValueNotifier(const []);

  @override
  ValueListenable<List<CrashLogEntry>> get recentErrors => _errors;

  @override
  void installGlobalHandlers() {
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      recordError(
        details.exception,
        details.stack ?? StackTrace.current,
        reason: details.context?.toDescription(),
        fatal: true,
      );
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      recordError(error, stack, reason: 'PlatformDispatcher.onError', fatal: true);
      return true;
    };
  }

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
    bool fatal = false,
  }) async {
    var sent = false;
    if (_firebaseAvailable) {
      try {
        await FirebaseCrashlytics.instance.recordError(
          error,
          stackTrace,
          reason: reason,
          fatal: fatal,
        );
        sent = true;
      } catch (e) {
        debugPrint('FirebaseCrashlytics fallback: $e');
      }
    }

    final entry = CrashLogEntry(
      message: reason != null ? '$reason: $error' : error.toString(),
      fatal: fatal,
      timestamp: DateTime.now(),
      forwardedToCrashlytics: sent,
      stackTrace: stackTrace.toString().split('\n').take(6).join('\n'),
    );
    _errors.value = [entry, ..._errors.value].take(50).toList(growable: false);
  }
}
