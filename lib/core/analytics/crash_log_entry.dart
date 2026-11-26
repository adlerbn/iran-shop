import 'package:equatable/equatable.dart';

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
