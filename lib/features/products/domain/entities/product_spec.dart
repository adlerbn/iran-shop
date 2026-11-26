import 'package:equatable/equatable.dart';

class ProductSpec extends Equatable {
  const ProductSpec({required this.label, required this.value});

  final String label;
  final String value;

  @override
  List<Object?> get props => [label, value];
}
