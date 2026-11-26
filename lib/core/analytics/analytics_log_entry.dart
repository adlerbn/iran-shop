import 'package:equatable/equatable.dart';

class AnalyticsLogEntry extends Equatable {
  const AnalyticsLogEntry({
    required this.name,
    required this.parameters,
    required this.timestamp,
    required this.forwardedToFirebase,
  });

  final String name;
  final Map<String, Object> parameters;
  final DateTime timestamp;
  final bool forwardedToFirebase;

  @override
  List<Object?> get props => [name, parameters, timestamp, forwardedToFirebase];
}
